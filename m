From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.orange3: setup direct dependencies to fetch from GitHub + bump
Date: Mon, 30 Dec 2024 17:25:04 +0000
Message-ID: <354279.rc1899689927@nixpkgs.nixlore.dev>
In-Reply-To: <354279.rc1899359030@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev> <354279.rc1899359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279#discussion_r1899689927
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -1,5 +1,6 @@
>  {

Done, I'll try to inline the tests to check if that cycle issue is solved.
