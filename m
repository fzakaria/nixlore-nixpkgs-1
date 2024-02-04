From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add avisynth support
Date: Sun, 04 Feb 2024 12:42:12 +0000
Message-ID: <286255.rc1477305965@nixpkgs.nixlore.dev>
In-Reply-To: <286255.r1861419304@nixpkgs.nixlore.dev>
References: <286255@nixpkgs.nixlore.dev> <286255.r1861419304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286255#discussion_r1477305965
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avisynthplus/package.nix b/pkgs/by-name/av/avisynthplus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      (fetchpatch {
> +        name = "fix-absolute-path.patch";
> +        url = "https://github.com/AviSynth/AviSynthPlus/commit/818983691e962ec3e590fcad07032f8a139a6b16.patch";
> +        hash = "sha256-4yUOnjtOroX+bhNUKbYz/giKaslzYdwPaaJWNkrTBr4=";
> +      })
> +    ];
> +
> +    buildInputs = [ cmake ];

```suggestion
    nativeBuildInputs = [ cmake ];
    
    strictDeps = true;
```
