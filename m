From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poliedros: init at 1.0.1
Date: Sat, 03 May 2025 21:53:54 +0000
Message-ID: <402192.rc2072472845@nixpkgs.nixlore.dev>
In-Reply-To: <402192.rc2072471396@nixpkgs.nixlore.dev>
References: <402192@nixpkgs.nixlore.dev> <402192.rc2072471396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402192#discussion_r2072472845
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  python3Packages,

it seems like I was wrong yeah, I thought it would have the same behavior as in development/python-modules I'm sorry for causing all this trouble
