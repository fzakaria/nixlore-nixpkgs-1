From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Fri, 20 Dec 2024 11:41:21 +0000
Message-ID: <363930.rc1893838091@nixpkgs.nixlore.dev>
In-Reply-To: <363930.patch.14f5d0dd5c89@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.patch.14f5d0dd5c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1893838091
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  setuptools,
> +  setuptools-rust,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-kadmin-rs";
> +  version = "0.4.0";

This should be 0.5.2
