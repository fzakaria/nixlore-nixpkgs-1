From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgv: init at 0.0.1
Date: Sat, 09 Aug 2025 09:32:35 +0000
Message-ID: <396728.rc2264632263@nixpkgs.nixlore.dev>
In-Reply-To: <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
References: <396728@nixpkgs.nixlore.dev> <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396728#discussion_r2264632263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgv/package.nix b/pkgs/by-name/tg/tgv/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-4yF5xaqMF9wMFRtTw33KjTH9V4rU7eCXT+HVtSBl7hE=";
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Explore genomes in the terminal.";

```suggestion
    description = "Explore genomes in the terminal";
```
Not end with a period (or any punctuation for that matter).
