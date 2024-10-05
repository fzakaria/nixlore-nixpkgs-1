From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Sat, 05 Oct 2024 00:53:58 +0000
Message-ID: <346059.rc1788442408@nixpkgs.nixlore.dev>
In-Reply-To: <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1788442408
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -452,63 +457,66 @@
> [...]
>    migrate to OpenCV 4.
>  
> -- The `tvheadend` package and the `services.tvheadend` module have been
> -  removed as nobody was willing to maintain them and they were stuck on
> -  an unmaintained version that required FFmpeg 4; please see [pull
> +- `tvheadend` package and the `services.tvheadend` module have been
> +  removed due to lack of maintenance in nixpkgs and being stuck on
> +  a version that required FFmpeg 4. Please see the related [pull

The version that requires FFmpeg 4 is from a release branch that is unmaintained upstream, so I think removing “unmaintained” here loses some nuance.
