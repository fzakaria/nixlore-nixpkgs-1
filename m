From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Tue, 20 May 2025 14:39:34 +0000
Message-ID: <409075.rc2098159391@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2098086912@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2098086912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2098159391
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/ms-edit/package.nix b/pkgs/by-name/ms/ms-edit/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-DEzjfrXSmum/GJdYanaRDKxG4+eNPWf5echLhStxcIg=";
> +  # Requires nightly features
> +  env.RUSTC_BOOTSTRAP = 1;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

Look, if you perceive this as harassment (_Warning, big words are out !_), I’m genuinely sorry, that’s not my intention at all, but I cannot help further in that regard. My goal is to ensure high-quality/best contributions in `nixpkgs` and to provide fast, constructive feedback. If you prefer not to address the suggestions I have made, that’s your choice, but in turn, I won’t take responsibility for merging the changes. It’s a give-and-take process. Keep that in mind too.
