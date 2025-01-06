From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Mon, 06 Jan 2025 20:22:40 +0000
Message-ID: <347194.rc1904601078@nixpkgs.nixlore.dev>
In-Reply-To: <347194.patch.4fae2f59eeb9@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.patch.4fae2f59eeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1904601078
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -140,6 +140,8 @@
>  
>  - The behavior of the `networking.nat.externalIP` and `networking.nat.externalIPv6` options has been changed. `networking.nat.forwardPorts` now only forwards packets destined for the specified IP addresses.
>  
> +- `python3Packages.conda` now uses `__structuredAttrs = true`.
> +

Since we don't expect any user-facing changes, I don't think this needs to be mentioned.
