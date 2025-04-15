From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapitester: init at 0.5
Date: Tue, 15 Apr 2025 19:10:21 +0000
Message-ID: <398429.rc2045287619@nixpkgs.nixlore.dev>
In-Reply-To: <398429.patch.9746d9835bba@nixpkgs.nixlore.dev>
References: <398429@nixpkgs.nixlore.dev> <398429.patch.9746d9835bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398429#discussion_r2045287619
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 hidapitester $out/bin/hidapitester
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Simple command-line program to test HIDAPI ";

```suggestion
    description = "Simple command-line program to test HIDAPI";
```
