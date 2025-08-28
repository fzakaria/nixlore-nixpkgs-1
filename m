From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Thu, 28 Aug 2025 21:32:38 +0000
Message-ID: <400661.rc2308600817@nixpkgs.nixlore.dev>
In-Reply-To: <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev> <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#discussion_r2308600817
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +    buildInputs = [
> +      elfutils
> +      ffmpeg_6-headless
> +      libgbm
> +      libpulseaudio
> +      libva
> +      libxkbcommon

> Thanks for the review! There's an open issue I plan to address (https://github.com/NixOS/nixpkgs/issues/434341) if it lands on the main branch before this is merged.

It has reached nixos-unstable, you can rebase

```suggestion
      libxkbcommon
      libxml2_13
```
