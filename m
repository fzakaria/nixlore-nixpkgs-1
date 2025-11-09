From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Sun, 09 Nov 2025 08:18:19 +0000
Message-ID: <390624.rc2507693713@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc2507286080@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc2507286080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2507693713
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
> @@ -0,0 +1,231 @@
> [...]
> +  dockerTools,
> +  writeText,
> +  writeClosure,
> +  runCommand,
> +  nixosTests,
> +}:
> +
> +rec {

I stuffed `toOCIImage` and `mkDockerToolsDropin` in a let-binding now. Is that preferrable?
