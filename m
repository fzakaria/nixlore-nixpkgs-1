From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Fri, 21 Mar 2025 17:16:26 +0000
Message-ID: <385040.c2743984064@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2743984064
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

↑ rebase, followed by `pkgs` → `hostPkgs` in `runTest` to make the test runner happier for Darwin support :|

@SuperSandro2000 … if you are going to make suggestions to switch the testing mechanism in the middle of a review, can you please at least review the changes?
