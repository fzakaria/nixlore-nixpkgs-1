From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 20:42:28 +0000
Message-ID: <356826.rc1852860890@nixpkgs.nixlore.dev>
In-Reply-To: <356826.rc1852647383@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.rc1852647383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1852860890
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  npmHooks,
> +  lib,
> +  openssl,
> +}:
> +
> +let
> +  tauri = cargo-tauri;
> +

thats what `nix run '.#nixfmt-rfc-style'` did..
