From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 15:42:40 +0000
Message-ID: <278956.rc1449049636@nixpkgs.nixlore.dev>
In-Reply-To: <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449049636
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
> +`runAsRoot` _optional_
> +
> +: A bash script that will run as root inside a VM that contains the existing layers of the base image and the new generated layer (including the files from `copyToRoot`).
> +  This can be seen as an equivalent of `RUN ...` in a `Dockerfile`.
> +  A value of `null` means that this step in the image generation process will be skipped.
> +
> +  :::{.caution}
> +  Using this attribute requires the `kvm` device to be available.

```suggestion
  Using this attribute requires the `kvm` device to be available, see [`system-features`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=kvm#conf-system-features)
```
