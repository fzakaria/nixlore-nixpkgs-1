From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: Fix textual version
Date: Sun, 29 Sep 2024 05:12:09 +0000
Message-ID: <345228.rc1779909929@nixpkgs.nixlore.dev>
In-Reply-To: <345228.rc1779909896@nixpkgs.nixlore.dev>
References: <345228@nixpkgs.nixlore.dev> <345228.rc1779909896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345228#discussion_r1779909929
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -34,6 +33,21 @@ python3.pkgs.buildPythonApplication rec {
>      python-dateutil
>      pyyaml
>      textual

Looks like the other reference got left in there, so it's picking up the new version, as well.
