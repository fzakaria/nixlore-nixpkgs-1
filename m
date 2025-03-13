From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Make it possible to set alternative LS_COLORS
Date: Thu, 13 Mar 2025 16:45:27 +0000
Message-ID: <389316.c2721952475@nixpkgs.nixlore.dev>
In-Reply-To: <389316@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316#issuecomment-2721952475
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break on the default value if the user doesn't set it themselves:
> 
> ```
>        … while evaluating the option `programs.bash.lsColorsFile':
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: A definition for option `programs.bash.lsColorsFile' is not of type `absolute path'. Definition values:
>        - In `/nix/store/qqj96w11yl7hb3drm6xy1nqlx2hkkj4k-source/nixos/modules/programs/bash/ls-colors.nix': ""
> ```

I made quick fix, can you review https://github.com/NixOS/nixpkgs/pull/389549?
