From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cross-seed: add 'useGenConfigDefaults'
Date: Sun, 13 Apr 2025 19:48:58 +0000
Message-ID: <398420.rc2041196564@nixpkgs.nixlore.dev>
In-Reply-To: <398420.rc2041191427@nixpkgs.nixlore.dev>
References: <398420@nixpkgs.nixlore.dev> <398420.rc2041191427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398420#discussion_r2041196564
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
> @@ -40,6 +49,16 @@ in
>        description = "Cross-seed config directory";
>      };
>  
> +    useGenConfigDefaults = mkEnableOption "" // {

Yeah sure.
