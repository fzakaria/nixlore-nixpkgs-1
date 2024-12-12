From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.splunk-sdk: init at 2.1.0
Date: Thu, 12 Dec 2024 06:17:18 +0000
Message-ID: <364328.rc1881448969@nixpkgs.nixlore.dev>
In-Reply-To: <364328.patch.ad253f9d6731@nixpkgs.nixlore.dev>
References: <364328@nixpkgs.nixlore.dev> <364328.patch.ad253f9d6731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364328#discussion_r1881448969
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "splunk-sdk";
> +  version = "2.1.0";

```suggestion
  version = "2.1.0";
  pyproject = true;
```
