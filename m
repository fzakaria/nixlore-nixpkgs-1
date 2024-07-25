From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 25 Jul 2024 08:19:36 +0000
Message-ID: <322593.rc1691040780@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.22e16c025fbc@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.22e16c025fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1691040780
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
> @@ -9,6 +9,7 @@
>    pygments,
>    pytestCheckHook,
>    pythonOlder,
> +  pythonRelaxDepsHook,

```suggestion
```
We no longer need to add `pythonRelaxDepsHook` explicitly.
