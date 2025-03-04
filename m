From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 17:49:56 +0000
Message-ID: <387029.rc1979939549@nixpkgs.nixlore.dev>
In-Reply-To: <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev> <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029#discussion_r1979939549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -528,6 +528,8 @@
>  
>  - `services.avahi.ipv6` now defaults to true.
>  
> +- hddfancontrol has been updated to 2.0.1. See the [migration guide](https://github.com/desbma/hddfancontrol/tree/master?tab=readme-ov-file#migrating-from-v1x), as there are breaking changes.

```suggestion
- hddfancontrol has been updated to major release 2. See the [migration guide](https://github.com/desbma/hddfancontrol/tree/master?tab=readme-ov-file#migrating-from-v1x), as there are breaking changes.
```
We don't want to care if 2.0.2 is released by Mai.
