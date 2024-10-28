From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobdrop: init at 2.1
Date: Mon, 28 Oct 2024 15:22:29 +0000
Message-ID: <346632.rc1819268158@nixpkgs.nixlore.dev>
In-Reply-To: <346632.patch.8d082b97abfb@nixpkgs.nixlore.dev>
References: <346632@nixpkgs.nixlore.dev> <346632.patch.8d082b97abfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346632#discussion_r1819268158
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blobdrop/package.nix b/pkgs/by-name/bl/blobdrop/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
> +  ];
> +
> +  doCheck = true;
> +
> +  preCheck = ''
> +    export QT_QPA_PLATFORM=offscreen

Good to know
