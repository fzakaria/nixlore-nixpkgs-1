From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Tue, 07 Jan 2025 06:01:41 +0000
Message-ID: <347194.rc1904944566@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1904612195@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1904612195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1904944566
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -142,6 +142,8 @@
>  
>  - `python3Packages.conda` now uses `__structuredAttrs = true`.
>  
> +- `python3Packages.tensorflow` now uses `__structuredAttrs = true`.
> +

This might break user-side overriding via `overrideAttrs`. I'm unsure if we need to keep such interface stable anyway.
