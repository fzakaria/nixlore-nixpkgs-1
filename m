From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 16:04:41 +0000
Message-ID: <361114.rc1866121423@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2473112944@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2473112944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866121423
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +  ```console
> +  SGVsbG8gd29ybGQhCg==
> +  ```
> +  :::
> +*/
> +{
> +  name,
> +  version ? null,

Packages typically use `pname` and `version` -- are you imagining this is sort of like a "wrapper" around the underlying program, like [`makeWrapper`](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper)?

See https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments for an example of a typical wrapper.
