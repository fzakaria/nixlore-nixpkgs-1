From: "rohanssrao" <rohanssrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumafly: init at 3.2.0.0
Date: Thu, 02 May 2024 13:28:43 +0000
Message-ID: <306907.rc1587638810@nixpkgs.nixlore.dev>
In-Reply-To: <306907.rc1587612671@nixpkgs.nixlore.dev>
References: <306907@nixpkgs.nixlore.dev> <306907.rc1587612671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306907#discussion_r1587638810
X-GitHub-Login: rohanssrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  runtimeDeps = [
> +    zlib
> +    icu
> +    fontconfig
> +    openssl
> +    xorg.libX11
> +    xorg.libICE
> +    xorg.libSM

```
error: undefined variable 'libX11'
       at /home/runner/work/nixpkgs/nixpkgs/pkgs/by-name/lu/lumafly/package.nix:39:5:
           38|     openssl
           39|     libX11
             |     ^
           40|     libICE
```
