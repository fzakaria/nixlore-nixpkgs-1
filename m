From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microcodeAmd-platomav: init at 0-unstable-2025-04-13
Date: Fri, 07 Feb 2025 10:59:30 +0000
Message-ID: <336331.rc1946352403@nixpkgs.nixlore.dev>
In-Reply-To: <336331.rc1943020812@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev> <336331.rc1943020812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331#discussion_r1946352403
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcodeAmd-platomav/package.nix b/pkgs/by-name/mi/microcodeAmd-platomav/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      mkdir -p kernel/x86/microcode
> +      find ./ -name microcode_amd\*.bin -print0 | sort -z |\
> +        xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
> +
> +      runHook postBuild
> +    '';
> +
> +  # Same as microcodeAmd package

Skill issue on my side, I don't know how to do that :sweat_smile:
