From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: 0.6.1 -> 0.7.0
Date: Sat, 10 Aug 2024 02:57:43 +0000
Message-ID: <333589.rc1712509478@nixpkgs.nixlore.dev>
In-Reply-To: <333589.patch.d64658d11a71@nixpkgs.nixlore.dev>
References: <333589@nixpkgs.nixlore.dev> <333589.patch.d64658d11a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333589#discussion_r1712509478
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ts1-signatures/default.nix b/pkgs/development/python-modules/ts1-signatures/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  dpkt,
> +  pyyaml,
> +  pythonOlder,
> +  pytestCheckHook,
> +}:
> +buildPythonPackage rec {
> +  pname = "ts1-signatures";
> +  version = "unstable-2024-08-10";

```suggestion
  version = "0-unstable-2024-08-10";
```
