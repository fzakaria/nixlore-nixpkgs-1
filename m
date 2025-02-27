From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.9.5 -> 1.9.12
Date: Thu, 27 Feb 2025 11:23:07 +0000
Message-ID: <384909.rc1973390318@nixpkgs.nixlore.dev>
In-Reply-To: <384909.patch.176a1ead8e48@nixpkgs.nixlore.dev>
References: <384909@nixpkgs.nixlore.dev> <384909.patch.176a1ead8e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384909#discussion_r1973390318
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
> @@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
>    # by default only 70.02% coverage is reached

if you've changed 70 -> 68 should probably update this comment
