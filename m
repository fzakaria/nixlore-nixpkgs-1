From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Sat, 08 Nov 2025 21:24:54 +0000
Message-ID: <390624.rc2507183836@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc1999773588@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc1999773588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2507183836
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      be the output of a `dockerTools.buildImage` call.
> +    - `name` (string): The name of the resulting OCI image. If not provided, the name of the
> +      Docker-style tarball will be used (with the `.tar.gz` suffix removed).
> +    - `outputFormat` (string): The format of the resulting OCI image. Must be one of:
> +      - `directory`: The output will be an OCI directory.
> +      - `tarball`: The output will be a tarball of an OCI directory.
> +  */
> +  toOCIImage =

Thanks! This was helpful. Integrated it now.
