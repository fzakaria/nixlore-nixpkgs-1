From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choparp: init at 0-unstable-2021-04-23
Date: Tue, 29 Oct 2024 06:00:22 +0000
Message-ID: <346415.rc1820136604@nixpkgs.nixlore.dev>
In-Reply-To: <346415.patch.0f3a58d8b80f@nixpkgs.nixlore.dev>
References: <346415@nixpkgs.nixlore.dev> <346415.patch.0f3a58d8b80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346415#discussion_r1820136604
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choparp/package.nix b/pkgs/by-name/ch/choparp/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +  libpcap,
> +  installShellFiles,

```suggestion
  installShellFiles,
  installManPage,
```
