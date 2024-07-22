From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: enable serving of media files by default
Date: Mon, 22 Jul 2024 01:04:21 +0000
Message-ID: <323604.c2241862221@nixpkgs.nixlore.dev>
In-Reply-To: <323604@nixpkgs.nixlore.dev>
References: <323604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323604#issuecomment-2241862221
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this tested? Simply adding `services.tandoor-recipes.enable = true;` results in the following:

```
       error: A definition for option `systemd.services.tandoor-recipes.environment.GUNICORN_MEDIA' is not of type `null or string or path or package'. Definition values:
       - In `/nix/store/ng89m45sazkqbxiz676qyyzg347q6x3w-source/nixos/modules/services/misc/tandoor-recipes.nix': true
```
