From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Thu, 20 Mar 2025 18:31:31 +0000
Message-ID: <385040.rc2006227415@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2006075288@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2006075288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2006227415
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
> @@ -0,0 +1,318 @@
> +import ../../make-test-python.nix (

It would have been nice if this was noted as something new & with a link to docs if possible. When I initially wrote these tests at Thaiger Sprint earlier this year not a soul had mentioned it as a new thing or something to keep in mind. It required refactoring 4 (2 previously-untouched) files—one of which is a massive diff that looks like a deleted/created file since the `git mv` doesn’t pick up in the overall view, just the by-commit views. This wasn’t a trivial *just use `runTest`*, but a refactor that increases the size of this already-bigger-than-I-would-like, already-split-up-into-5-smaller-merged-PRs by like 130%. I was trying to keep the size of this manageable to review.

But yes. It is now done… & at 01:30 in hopes @SuperSandro2000 might re-review this by the time I wake up.
