From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Thu, 23 Nov 2023 19:27:50 +0000
Message-ID: <269475.rc1403684064@nixpkgs.nixlore.dev>
In-Reply-To: <269475.patch.05f1bc9654f1@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev> <269475.patch.05f1bc9654f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#discussion_r1403684064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -26,4 +26,5 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> -- Create the first release note entry in this section!
> +- `addHardwareRunpath` has been added to facilitate the deprecation of the old `addOpenGLRunpath` setuphook. This change is motivated by the desire to align usage of the setuphook with the evolving usages cases which now include all hardware acceleration.

```suggestion
- `addHardwareRunpath` has been added to facilitate the deprecation of the old `addOpenGLRunpath` setuphook. This change is motivated by the desire to align usage of the setuphook with the evolving usage which now include all hardware acceleration.
```
