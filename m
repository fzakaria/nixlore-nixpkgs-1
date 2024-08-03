From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-bestsource: init at R6
Date: Sat, 03 Aug 2024 00:13:08 +0000
Message-ID: <331874.rc1702414857@nixpkgs.nixlore.dev>
In-Reply-To: <331874.r2216554366@nixpkgs.nixlore.dev>
References: <331874@nixpkgs.nixlore.dev> <331874.r2216554366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331874#discussion_r1702414857
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth-bestsource/default.nix b/pkgs/development/libraries/vapoursynth-bestsource/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    homepage = "https://github.com/vapoursynth/bestsource";
> +    license = with licenses; [
> +      mit
> +      wtfpl
> +      gpl2Plus
> +    ];
> +    maintainers = with maintainers; [ snaki ];
> +  };

- #208242
```suggestion
  meta = {
    description = "Wrapper library around FFmpeg that ensures sample and frame accurate access to audio and video";
    homepage = "https://github.com/vapoursynth/bestsource";
    license = with lib.licenses; [
      mit
      wtfpl
      gpl2Plus
    ];
    maintainers = with lib.maintainers; [ snaki ];
  };
```
