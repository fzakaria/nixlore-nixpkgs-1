From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Sun, 26 May 2024 15:37:07 +0000
Message-ID: <313358.rc1615226311@nixpkgs.nixlore.dev>
In-Reply-To: <313358.patch.1955d528b962@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.patch.1955d528b962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1615226311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -4,6 +4,7 @@
>  , bash-completion
>  , pkg-config
>  , perl
> +, withPython ? true, python3

This should by default be false because we don't need the binding in the normal package, do we?
