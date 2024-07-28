From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: clean and fix genericBuild
Date: Sun, 28 Jul 2024 06:40:55 +0000
Message-ID: <330588.rc1694113406@nixpkgs.nixlore.dev>
In-Reply-To: <330588.patch.6b3965ed806c@nixpkgs.nixlore.dev>
References: <330588@nixpkgs.nixlore.dev> <330588.patch.6b3965ed806c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330588#discussion_r1694113406
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -26,7 +26,6 @@ in
>  { pname

definition `version` is not used
