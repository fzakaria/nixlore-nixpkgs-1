From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-stakeholder: init at 0-unstable-2025-03-15
Date: Sat, 15 Mar 2025 23:48:44 +0000
Message-ID: <390236.rc1997418680@nixpkgs.nixlore.dev>
In-Reply-To: <390236.patch.8333a23b7d9f@nixpkgs.nixlore.dev>
References: <390236@nixpkgs.nixlore.dev> <390236.patch.8333a23b7d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390236#discussion_r1997418680
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-stakeholder/package.nix b/pkgs/by-name/ru/rust-stakeholder/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "rust-stakeholder";
> +  version = "unstable-2025-03-15";

```suggestion
  version = "0-unstable-2025-03-15";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
