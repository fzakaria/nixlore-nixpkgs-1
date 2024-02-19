From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-music: 3.1.0 -> 3.2.2, little cleanup
Date: Mon, 19 Feb 2024 00:22:39 +0000
Message-ID: <286804.rc1493885479@nixpkgs.nixlore.dev>
In-Reply-To: <286804.patch.9c52c605731d@nixpkgs.nixlore.dev>
References: <286804@nixpkgs.nixlore.dev> <286804.patch.9c52c605731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286804#discussion_r1493885479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -51,17 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      x86_64-linux = "sha256-Oy11V7FXfVhLUR9gX0sjQEFuVPFpbaVdT518oOSLcvA=";
> -      aarch64-linux = "sha256-6nXemaGiQjp2stjjKItPJ62VcH5Q5pRf63qKtl2haXI=";
> -      x86_64-darwin = "sha256-jSMAw+AMD63vqPckZjblw4EDngA4E8h0WlsZu3hUShY=";
> -      aarch64-darwin = "sha256-zujXURpIcw7IOw63AW167h6cywYXydhHZMzA2apGZAs=";
> +      x86_64-linux = "sha256-V6CSawxBWFbXmAPbck0xCXqRlANpqFAoqSAB4Duf8qM=";
> +      aarch64-linux = "sha256-cqBn35soV14CmobKt0napRELio4HKKA8Iw3QSWTxzP8=";
> +      x86_64-darwin = "sha256-XK7qof8HQ4qf7Dwql04+0yWvHOPI5YanfID+y1VuM+Y=";
> +      aarch64-darwin = "sha256-VrQdKrji/U4xjRfav87voUEisewukVRB4zAUBW4HOIw=";

```suggestion
      x86_64-darwin = "sha256-DY9T1N8Hxr57/XisYT+u2+hQvYMIiyQ3UHeTuA6BhSY=";
      aarch64-darwin = "sha256-3Zk0SyhVKaz5QdO69/xzWFZj9ueJS6GLWhfW7odWvHc=";
```
