From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: 3.9.5 -> 3.9.5-unstable-2024-06-23
Date: Tue, 12 Nov 2024 06:35:16 +0000
Message-ID: <355356.rc1837550644@nixpkgs.nixlore.dev>
In-Reply-To: <355356.patch.49f511eb5541@nixpkgs.nixlore.dev>
References: <355356@nixpkgs.nixlore.dev> <355356.patch.49f511eb5541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355356#discussion_r1837550644
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
> @@ -1,33 +1,37 @@
> [...]
> +    "-X main.Version=${version}"
> +  ];
> +
>    nativeInstallCheckInputs = [
>      versionCheckHook
>    ];
>    doInstallCheck = true;
>    versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";

You can merge future bumps yourself if you add `passthru.updateScript`.
