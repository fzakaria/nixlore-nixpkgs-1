From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Sat, 22 Mar 2025 14:01:05 +0000
Message-ID: <385040.rc2008778218@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2006075288@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2006075288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2008778218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
> @@ -0,0 +1,318 @@
> +import ../../make-test-python.nix (

The relevant issue is currently pinned https://github.com/NixOS/nixpkgs/issues/386873
