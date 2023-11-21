From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Tue, 21 Nov 2023 10:05:35 +0000
Message-ID: <268729.rc1400326762@nixpkgs.nixlore.dev>
In-Reply-To: <268729.patch.d0cf4be18bcb@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.patch.d0cf4be18bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1400326762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  semantic-version,
> +  cryptography,
> +  scapy,
> +  fetchFromGitHub,
> +}:
> +buildPythonPackage rec {
> +  pname = "plugp100";
> +  version = "v3.13.1";

```suggestion
  version = "3.13.1";
```
please also adjust the commit title

Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes) when naming your commits.
