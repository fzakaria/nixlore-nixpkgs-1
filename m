From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 22:41:32 +0000
Message-ID: <296718.rc1542122271@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.404d79c3d068@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.404d79c3d068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1542122271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildGoModule, fetchFromGitHub, olm, config, ... }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, olm, config }:
```
