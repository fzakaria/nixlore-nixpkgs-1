From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: clean and fix genericBuild
Date: Sun, 28 Jul 2024 08:27:20 +0000
Message-ID: <330588.rc1694175889@nixpkgs.nixlore.dev>
In-Reply-To: <330588.rc1694113406@nixpkgs.nixlore.dev>
References: <330588@nixpkgs.nixlore.dev> <330588.rc1694113406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330588#discussion_r1694175889
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -26,7 +26,6 @@ in
>  { pname

Hey @inclyc, what about ignoring errors not relevant to the PR, such as existing ones?
