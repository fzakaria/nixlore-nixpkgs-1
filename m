From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fixVersioneerSourcesHook: init
Date: Wed, 02 Jul 2025 13:08:13 +0000
Message-ID: <417859.rc2180024360@nixpkgs.nixlore.dev>
In-Reply-To: <417859.rc2155280463@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev> <417859.rc2155280463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859#discussion_r2180024360
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/birch/default.nix b/pkgs/development/python-modules/birch/default.nix
> @@ -20,6 +21,7 @@ buildPythonPackage rec {
>      repo = "birch";
>      rev = "v${version}";

I didn't really touch that line, only hash. But I've updated it anyway.
