From: "JoanMassachs" <JoanMassachs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1ddc: init at 1.2.0
Date: Wed, 15 May 2024 09:41:44 +0000
Message-ID: <310288.rc1601315727@nixpkgs.nixlore.dev>
In-Reply-To: <310288.rc1601229698@nixpkgs.nixlore.dev>
References: <310288@nixpkgs.nixlore.dev> <310288.rc1601229698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310288#discussion_r1601315727
X-GitHub-Login: JoanMassachs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = ''
> +      Control external displays using DDC/CI on Apple Silicon Macs
> +    '';
> +    homepage = "https://github.com/waydabber/m1ddc";
> +    license = lib.licenses.mit;
> +    mainProgram = "m1ddc";
> +    maintainers = [ lib.maintainers.joanmassachs ];
> +    platforms = [ "aarch64-darwin" ];

Well, the m1ddc readme says that it does not support Intel Macs, only Apple Silicon Macs. Even if ofborg managed to compile it, I imagine that the tool would not work
