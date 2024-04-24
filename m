From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Wed, 24 Apr 2024 06:05:40 +0000
Message-ID: <306447.rc1577316284@nixpkgs.nixlore.dev>
In-Reply-To: <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1577316284
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    longDescription = ''
> +      SoundConverter reads anything the GStreamer library can read,
> +      and writes WAV, FLAC, MP3, AAC and Ogg Vorbis files.
> +      Uses Python and GTK+ GUI toolkit, and runs on X Window System.
> +    '';
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [

```suggestion
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
```
