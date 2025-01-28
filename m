From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmtui: init at 0.1.1
Date: Tue, 28 Jan 2025 08:43:13 +0000
Message-ID: <377364.rc1931742389@nixpkgs.nixlore.dev>
In-Reply-To: <377364.patch.1d706ae8086e@nixpkgs.nixlore.dev>
References: <377364@nixpkgs.nixlore.dev> <377364.patch.1d706ae8086e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377364#discussion_r1931742389
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmtui/package.nix b/pkgs/by-name/mm/mmtui/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  cargoHash = "sha256-PQaS5aXG6MCVOKfM6Y7dvAd8BA/8BJQvnXTgitMwtf8=";
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  passthru.updateScript = gitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { };
```
