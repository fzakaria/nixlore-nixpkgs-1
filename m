From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deutex: init at 5.2.3
Date: Sat, 08 Mar 2025 14:16:38 +0000
Message-ID: <388088.rc1986089132@nixpkgs.nixlore.dev>
In-Reply-To: <388088.patch.4db9ab9dd57a@nixpkgs.nixlore.dev>
References: <388088@nixpkgs.nixlore.dev> <388088.patch.4db9ab9dd57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388088#discussion_r1986089132
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r src/deutex $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Doom-Utils/deutex/";

```suggestion
    homepage = "https://github.com/Doom-Utils/deutex/";
    changelog = "https://github.com/Doom-Utils/deutex/releases/tag/v${version}";
```
