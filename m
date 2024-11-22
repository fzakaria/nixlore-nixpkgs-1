From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vidcutter: init at 6.0.5.3
Date: Fri, 22 Nov 2024 10:02:37 +0000
Message-ID: <353504.rc1853661268@nixpkgs.nixlore.dev>
In-Reply-To: <353504.patch.d19b53a5719f@nixpkgs.nixlore.dev>
References: <353504@nixpkgs.nixlore.dev> <353504.patch.d19b53a5719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353504#discussion_r1853661268
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidcutter/package.nix b/pkgs/by-name/vi/vidcutter/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    description = "Modern yet simple multi-platform video cutter and joiner";
> +    longDescription = ''
> +      A modern, simple to use, constantly evolving and hella fast MEDIA CUTTER + JOINER
> +      with frame-accurate SmartCut technology, chapter support, media stream selection for audio + subtitle channels
> +      and blackdetect video filter support to automatically detect scene changes or skip commercials in digital TV recordings.
> +    '';
> +    homepage = "https://vidcutter.ozmartians.com/";
> +    changelog = "https://github.com/ozmartian/vidcutter/blob/master/CHANGELOG";

Changelog should point to current version
```suggestion
    changelog = "https://github.com/ozmartian/vidcutter/blob/refs/tags/${version}/CHANGELOG";
```
