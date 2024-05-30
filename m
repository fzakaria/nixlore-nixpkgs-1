From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Thu, 30 May 2024 20:19:41 +0000
Message-ID: <277386.rc1621385195@nixpkgs.nixlore.dev>
In-Reply-To: <277386@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1621385195
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravalib/default.nix b/pkgs/development/python-modules/stravalib/default.nix
> @@ -21,15 +22,16 @@ buildPythonPackage rec {
>    disabled = pythonOlder "3.9";
>  
>    src = fetchFromGitHub {
> +    rev = "c2561b6771fa88c5f9add1cf1b9807c4b4da3171";

This commit was reverted, see https://github.com/stravalib/stravalib/pull/462.
