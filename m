From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Fri, 26 Jul 2024 07:23:28 +0000
Message-ID: <321056.rc1692625310@nixpkgs.nixlore.dev>
In-Reply-To: <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1692625310
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/zaps166/QMPlay2/";
> +    description = "Qt-based Multimedia player";
> +    longDescription = ''
> +      QMPlay2 is a video and audio player. It can play all formats supported by
> +      FFmpeg, libmodplug (including J2B and SFX). It also supports Audio CD, raw
> +      files, Rayman 2 music and chiptunes. It contains YouTube and MyFreeMP3
> +      browser.

```suggestion
      QMPlay2 is a video and audio player. It can play all formats supported by
      FFmpeg and libmodplug (including J2B and SFX). It also supports Audio CDs, raw
      files, Rayman 2 music, and chiptunes. It contains YouTube and MyFreeMP3
      browsers.
```
This long description is still not great, but at least it's grammatically correct.
