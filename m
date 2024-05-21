From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: init at 3.5.1.75119
Date: Tue, 21 May 2024 16:37:28 +0000
Message-ID: <313158.rc1608633721@nixpkgs.nixlore.dev>
In-Reply-To: <313158.rc1607818738@nixpkgs.nixlore.dev>
References: <313158@nixpkgs.nixlore.dev> <313158.rc1607818738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313158#discussion_r1608633721
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      '';
> +    };
> +
> +    updateScript =
> +    let pkgFile = builtins.toString ./package.nix;
> +    in
> +    writeScript "update-${pname}" ''
> +      #!/usr/bin/env nix-shell

Done 👍
