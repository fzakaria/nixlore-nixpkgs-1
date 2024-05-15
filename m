From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1ddc: init at 1.2.0
Date: Wed, 15 May 2024 08:53:50 +0000
Message-ID: <310288.rc1601229698@nixpkgs.nixlore.dev>
In-Reply-To: <310288.patch.2e89aba14432@nixpkgs.nixlore.dev>
References: <310288@nixpkgs.nixlore.dev> <310288.patch.2e89aba14432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310288#discussion_r1601229698
X-GitHub-Login: Sigmanificient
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

does it only work with `aarch64-darwin`, maybe you could try `lib.platforms.darwin` and see how ofborg handle `x86-64_darwin`
