From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 16:03:59 +0000
Message-ID: <376176.rc1995842181@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.6f1cd5908696@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.6f1cd5908696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995842181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grist-core.nix b/nixos/tests/grist-core.nix
> @@ -0,0 +1,25 @@
> +import ./make-test-python.nix (

Migrate this to `runtTest` instead, see https://github.com/NixOS/nixpkgs/issues/38687.
