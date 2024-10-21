From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvmm: init at 0-unstable-2024-10-19
Date: Mon, 21 Oct 2024 00:17:05 +0000
Message-ID: <350104.rc1807979126@nixpkgs.nixlore.dev>
In-Reply-To: <350104.patch.c6b1e1cf52bb@nixpkgs.nixlore.dev>
References: <350104@nixpkgs.nixlore.dev> <350104.patch.c6b1e1cf52bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350104#discussion_r1807979126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvmm/package.nix b/pkgs/by-name/op/openvmm/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  protobuf,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "openvmm";
> +  version = "unstable-0-2024-10-19";

```suggestion
  version = "0-unstable-2024-10-19";
```
