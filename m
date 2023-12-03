From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nv-codec-headers: 12.0.16.0 -> 12.1.14.0, ffmpeg: 6.0 -> 6.1, jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Sun, 03 Dec 2023 21:55:12 +0000
Message-ID: <271905.rc1413214364@nixpkgs.nixlore.dev>
In-Reply-To: <271905.patch.3a9d9480cecb@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev> <271905.patch.3a9d9480cecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905#discussion_r1413214364
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -441,6 +439,7 @@ stdenv.mkDerivation (finalAttrs: {
>       *  External libraries
>       */
>      (enableFeature withAlsa "alsa")
> +    (optionalString withAribcaption "--enbale-libaribcaption")

```suggestion
    (optionalString withAribcaption "--enable-libaribcaption")
```
