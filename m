From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moodle-dl: 2.2.2.4 -> 2.3.7, add update script
Date: Thu, 06 Jun 2024 14:06:48 +0000
Message-ID: <307421.rc1629623138@nixpkgs.nixlore.dev>
In-Reply-To: <307421.patch.a406a5c66e6a@nixpkgs.nixlore.dev>
References: <307421@nixpkgs.nixlore.dev> <307421.patch.a406a5c66e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307421#discussion_r1629623138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmpppy/default.nix b/pkgs/development/python-modules/xmpppy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, gitUpdater
> +, six
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "xmpppy";
> +  version = "0.7.1";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
does that work after adding setuptools to build-system?
