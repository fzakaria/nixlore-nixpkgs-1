From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clink: init at 2024.12.07-unstable-2026-09-11
Date: Tue, 08 Jul 2025 01:30:37 +0000
Message-ID: <423352.rc2191296705@nixpkgs.nixlore.dev>
In-Reply-To: <423352.patch.f29c1d4e2b3d@nixpkgs.nixlore.dev>
References: <423352@nixpkgs.nixlore.dev> <423352.patch.f29c1d4e2b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423352#discussion_r2191296705
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clink/package.nix b/pkgs/by-name/cl/clink/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  sqlite,
> +  xxd,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "clink";
> +  version = "0-unstable-2024-12-07";

if you want the latest commit

```suggestion
  version = "2024.12.07-unstable-2025-06-25";
```

else if you want latest stable version

```suggestion
  version = "2024.12.07";
```
