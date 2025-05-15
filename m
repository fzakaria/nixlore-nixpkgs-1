From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-preflight: init at 0.5.1
Date: Thu, 15 May 2025 11:39:52 +0000
Message-ID: <407312.rc2090974554@nixpkgs.nixlore.dev>
In-Reply-To: <407312.patch.452b15e8f253@nixpkgs.nixlore.dev>
References: <407312@nixpkgs.nixlore.dev> <407312.patch.452b15e8f253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407312#discussion_r2090974554
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-preflight/package.nix b/pkgs/by-name/ca/cargo-preflight/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A custom Cargo subcommand to run local 'CI' on certain Git actions";

```suggestion
    description = "Custom Cargo subcommand to run local 'CI' on certain Git actions";
```
