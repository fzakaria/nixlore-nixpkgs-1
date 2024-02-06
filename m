From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-music: 3.1.0 -> 3.2.2, little cleanup
Date: Tue, 06 Feb 2024 20:57:03 +0000
Message-ID: <286804.rc1480531407@nixpkgs.nixlore.dev>
In-Reply-To: <286804.patch.9c52c605731d@nixpkgs.nixlore.dev>
References: <286804@nixpkgs.nixlore.dev> <286804.patch.9c52c605731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286804#discussion_r1480531407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -51,17 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    outputHashAlgo = "sha256";
>      outputHash = {
> -      x86_64-linux = "sha256-Oy11V7FXfVhLUR9gX0sjQEFuVPFpbaVdT518oOSLcvA=";
> -      aarch64-linux = "sha256-6nXemaGiQjp2stjjKItPJ62VcH5Q5pRf63qKtl2haXI=";
> +      x86_64-linux = "sha256-/C6S2WhS8J8sNlOCdEZRRuW6Q3gAOGOlAQXTVvK1Ln0=";
> +      aarch64-linux = "sha256-qgXfkfwr1kcVJvzhisFHv7qriOqvNxQXAbNS9ZTCr+E=";
>        x86_64-darwin = "sha256-jSMAw+AMD63vqPckZjblw4EDngA4E8h0WlsZu3hUShY=";
>        aarch64-darwin = "sha256-zujXURpIcw7IOw63AW167h6cywYXydhHZMzA2apGZAs=";

```suggestion
      x86_64-linux = "sha256-SOtueFJ+w6k9BQMbyd7xtbQ4CusExIEO5gMRywu4+0I=";
      aarch64-linux = "sha256-MHnVoQMqDvCqNpmV/lFKGlGJErXZEKPjdWfgEUszu90=";
      x86_64-darwin = "sha256-XK7qof8HQ3qf7Dwql04+0yWvHOPI5YanfID+y1VuM+Y=";
      aarch64-darwin = "sha256-zujXURpIcw7IOw63AW167h6cywYXydhHZMzA2apGZAs=";
```
