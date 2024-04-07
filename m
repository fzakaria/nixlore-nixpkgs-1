From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fzf: 0.47.0 -> 0.49.0
Date: Sun, 07 Apr 2024 19:35:29 +0000
Message-ID: <298692.rc1555048406@nixpkgs.nixlore.dev>
In-Reply-To: <298692.rc1555025388@nixpkgs.nixlore.dev>
References: <298692@nixpkgs.nixlore.dev> <298692.rc1555025388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298692#discussion_r1555048406
X-GitHub-Login: marsam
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

I think it's just the [`fish` setup that is different](https://github.com/junegunn/fzf?tab=readme-ov-file#setting-up-shell-integration)
https://github.com/NixOS/nixpkgs/assets/65531/19cfd446-9667-45eb-a80a-a2e9bca39e9b
