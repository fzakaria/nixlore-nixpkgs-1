From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntlmlib: init at 0.72
Date: Tue, 12 Mar 2024 20:31:38 +0000
Message-ID: <294582.rc1522075457@nixpkgs.nixlore.dev>
In-Reply-To: <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
References: <294582@nixpkgs.nixlore.dev> <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294582#discussion_r1522075457
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ntlmlib/default.nix b/pkgs/development/python-modules/ntlmlib/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  # deps
> +  cryptography,
> +  ...

```suggestion
  cryptography
```
