From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fzf: 0.47.0 -> 0.49.0
Date: Sun, 07 Apr 2024 18:23:20 +0000
Message-ID: <298692.rc1555025388@nixpkgs.nixlore.dev>
In-Reply-To: <298692.patch.9d27034ebaef@nixpkgs.nixlore.dev>
References: <298692@nixpkgs.nixlore.dev> <298692.patch.9d27034ebaef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298692#discussion_r1555025388
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
> @@ -30,7 +30,7 @@ in
>      '';
>  
>      programs.fish.interactiveShellInit = ''
> -      eval "$(${getExe pkgs.fzf} --fish)"
> +      ${getExe pkgs.fzf} --fish | source

Should we do this for the others as well?
