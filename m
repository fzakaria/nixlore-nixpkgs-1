From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruri: init at 3.8
Date: Sun, 13 Apr 2025 01:48:37 +0000
Message-ID: <398079.rc2040868384@nixpkgs.nixlore.dev>
In-Reply-To: <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
References: <398079@nixpkgs.nixlore.dev> <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398079#discussion_r2040868384
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ruri $out/bin/ruri
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A self-contained Linux container implementation";

```suggestion
    description = "Self-contained Linux container implementation";
```
