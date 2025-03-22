From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Sat, 22 Mar 2025 15:13:07 +0000
Message-ID: <385040.rc2008793837@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2006075288@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2006075288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2008793837
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
> @@ -0,0 +1,318 @@
> +import ../../make-test-python.nix (

That’s fine. I did the work. It is a nicer API. There are 2 problems tho:

1. it made me touch more files on an already large feature
2. & relatedly, it makes a big diff

Big diff scare reviewers off. I have been trying to get this merged for a month; that is why I broke out 5 separate merge requests to make this much smaller since it was scaring off potential reviewer (wouldn’t happen if we used Gerrit & could review by patch stack, but this is a different issue 😏).
