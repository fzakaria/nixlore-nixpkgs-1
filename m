From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update docs in ociTools, follow doc conventions
Date: Thu, 29 Feb 2024 15:11:20 +0000
Message-ID: <290886.rc1507743813@nixpkgs.nixlore.dev>
In-Reply-To: <290886.patch.c73de6fac35a@nixpkgs.nixlore.dev>
References: <290886@nixpkgs.nixlore.dev> <290886.patch.c73de6fac35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290886#discussion_r1507743813
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
> @@ -1,37 +1,104 @@
> [...]
> +`pkgs.ociTools` is a set of functions for creating runtime container bundles according to the [OCI runtime specification v1.0.0](https://github.com/opencontainers/runtime-spec/blob/v1.0.0/spec.md).
> +It makes no assumptions about the container runner you choose to use to run the created container.
> +
> +The set of functions in `pkgs.ociTools` currently does not handle the [OCI image specification](https://github.com/opencontainers/image-spec).
> +To understand the relationship between the image and the runtime specification, read the following excerpt from the image specification:
> +
> +> At a high-level an OCI implementation would download an OCI Image then unpack that image into an OCI Runtime filesystem bundle.
> +> At this point the OCI Runtime Bundle would be run by an OCI Runtime.

Could just inline the explanation into the flow.
