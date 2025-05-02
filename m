From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: init at 1.5.0-unstable-2025-03-16
Date: Fri, 02 May 2025 08:04:29 +0000
Message-ID: <403214.rc2071251861@nixpkgs.nixlore.dev>
In-Reply-To: <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
References: <403214@nixpkgs.nixlore.dev> <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403214#discussion_r2071251861
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    cmake --install . --prefix $out
> +  '';
> +
> +  meta = {
> +    description = "Implementation of the Diameter Protocol for Authentication, Authorization, and Accounting";

I feel like this is good enough for the short description. If we want to add more details, we can do so in a [meta.longDescription](https://github.com/NixOS/nixpkgs/blob/beddf554ee9fbc87dd5ed9f06f42c9d92f40c704/doc/stdenv/meta.chapter.md#longdescription-var-meta-longdescription)

```suggestion
    description = "Implementation of the Diameter Protocol";
```
