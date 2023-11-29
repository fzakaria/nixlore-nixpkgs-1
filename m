From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openshot-qt: 3.0.0 -> 3.1.1
Date: Wed, 29 Nov 2023 23:34:27 +0000
Message-ID: <270726.rc1409990623@nixpkgs.nixlore.dev>
In-Reply-To: <270726.patch.211b645d47d1@nixpkgs.nixlore.dev>
References: <270726@nixpkgs.nixlore.dev> <270726.patch.211b645d47d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270726#discussion_r1409990623
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot-audio.nix b/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
> @@ -60,16 +60,16 @@ stdenv.mkDerivation rec {
> [...]
>      longDescription = ''
>        OpenShot Audio Library (libopenshot-audio) is a program that allows the
>        high-quality editing and playback of audio, and is based on the amazing
>        JUCE library.
>      '';
> -    license = with licenses; gpl3Plus;
> +    license = with lib.licenses; [ gpl3Plus ];
>      maintainers = with maintainers; [ AndersonTorres ];

```suggestion
    maintainers = with lib.maintainers; [ AndersonTorres ];
```
See <https://gist.github.com/GrahamcOfBorg/2fc873d270b5eb882df0e5a2cc1e0d24>.
