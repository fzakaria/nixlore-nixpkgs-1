From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aegisub: 3.3.3 -> feature_11
Date: Fri, 05 Apr 2024 03:52:25 +0000
Message-ID: <301606.rc1552801649@nixpkgs.nixlore.dev>
In-Reply-To: <301606.patch.55bc3e565bf4@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev> <301606.patch.55bc3e565bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606#discussion_r1552801649
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/0001-bas-to-bs.patch b/pkgs/applications/video/aegisub/0001-bas-to-bs.patch
> @@ -0,0 +1,62 @@
> [...]
> +index da928b0..f207637 100644
> +--- a/README.md
> ++++ b/README.md
> +@@ -97,7 +97,7 @@ Apart from the dependencies for the TSTools version, there are some additional d
> + 
> +    The following VapourSynth plugins are used by the default scripts set in the default configuration:
> +    - [`lsmas`](https://github.com/AkarinVS/L-SMASH-Works): For LWLibavSource
> +-   - [`bas`](https://github.com/vapoursynth/bestaudiosource): For BestAudioSource

Please use `fetchpatch` instead of putting the patch in the tree.
