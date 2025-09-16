From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Tue, 16 Sep 2025 15:30:06 +0000
Message-ID: <357208.rc2352892984@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.2aaa09c7f095@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.2aaa09c7f095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r2352892984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -1,77 +1,109 @@
> [...]
> +
>  buildPythonPackage rec {
>    pname = "qiskit";
> -  # NOTE: This version denotes a specific set of subpackages. See https://qiskit.org/documentation/release_notes.html#version-history
> -  version = "2.1.1";
> -  pyproject = true;
> +  version = "2.1.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
we want to keep using the new pyproject variable
