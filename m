From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishy: init at 0.2.1
Date: Tue, 21 Jan 2025 10:28:08 +0000
Message-ID: <366546.rc1923466671@nixpkgs.nixlore.dev>
In-Reply-To: <366546.patch.52653625a7d7@nixpkgs.nixlore.dev>
References: <366546@nixpkgs.nixlore.dev> <366546.patch.52653625a7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366546#discussion_r1923466671
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishy/package.nix b/pkgs/by-name/fi/fishy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  meta = {
> +    description = "Create, manage and deploy p2panda schemas";
> +    homepage = "https://github.com/p2panda/fishy";

```suggestion
    homepage = "https://github.com/p2panda/fishy";
    changelog = "https://github.com/p2panda/fishy/blob/${src.rev}/CHANGELOG.md";
```
