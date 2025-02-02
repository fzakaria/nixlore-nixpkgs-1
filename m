From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonlight: init at 1.3.9; discord: added option to inject moonlight client mod; maintainers: add ilys
Date: Sun, 02 Feb 2025 03:51:24 +0000
Message-ID: <378711.rc1938393734@nixpkgs.nixlore.dev>
In-Reply-To: <378711.rc1938391497@nixpkgs.nixlore.dev>
References: <378711@nixpkgs.nixlore.dev> <378711.rc1938391497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378711#discussion_r1938393734
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Yet another Discord mod, focused on providing a decent user and developer experience";

Could you please elaborate? I am not sure, which of these guidelines I am breaking. Do you mean `decent`? https://nixos.org/manual/nixpkgs/stable/#var-meta-description
