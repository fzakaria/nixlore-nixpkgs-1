From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmate: init at 0.3.1
Date: Tue, 17 Jun 2025 10:11:56 +0000
Message-ID: <417473.rc2151884273@nixpkgs.nixlore.dev>
In-Reply-To: <417473.r2935034656@nixpkgs.nixlore.dev>
References: <417473@nixpkgs.nixlore.dev> <417473.r2935034656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417473#discussion_r2151884273
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziina/package.nix b/pkgs/by-name/zi/ziina/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-o4RQ2feBP/qt7iv8jUb1zyHJzurjqh+dW3W5qjEuO1o=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Instant terminal sharing; using Zellij. ";

```suggestion
    description = "Instant terminal sharing; using Zellij";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
