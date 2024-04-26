From: "cfergeau" <cfergeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: init at 0.5.0
Date: Fri, 26 Apr 2024 08:13:57 +0000
Message-ID: <306438.rc1580653746@nixpkgs.nixlore.dev>
In-Reply-To: <306438.patch.85c9003260c8@nixpkgs.nixlore.dev>
References: <306438@nixpkgs.nixlore.dev> <306438.patch.85c9003260c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306438#discussion_r1580653746
X-GitHub-Login: cfergeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vf/vfkit/support-apple-11-sdk.patch b/pkgs/by-name/vf/vfkit/support-apple-11-sdk.patch
> @@ -0,0 +1,827 @@
> [...]
> +index 4bcbcfb..8cecc78 100644
> +--- vendor/github.com/Code-Hex/vz/v3/virtualization_12.m
> ++++ vendor/github.com/Code-Hex/vz/v3/virtualization_12.m
> +@@ -8,6 +8,7 @@
> + 
> + bool vmCanStop(void *machine, void *queue)
> + {
> ++#ifdef INCLUDE_TARGET_OSX_12

This could be filed upstream at `github.com/Code-Hex/vz` (no idea if this would be accepted or not though )
