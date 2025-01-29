From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ttymer: init at 1.0.1
Date: Wed, 29 Jan 2025 20:19:46 +0000
Message-ID: <375920.rc1934528095@nixpkgs.nixlore.dev>
In-Reply-To: <375920.patch.7e4a5561a590@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev> <375920.patch.7e4a5561a590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920#discussion_r1934528095
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  meta = {
> +    description = "Simple command line timer for linux written in go";
> +    homepage = "https://github.com/darwincereska/ttymer";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ darwincereska ];

```suggestion
    maintainers = with lib.maintainers; [ darwincereska ];
    mainProgram = "ttymer";
```
