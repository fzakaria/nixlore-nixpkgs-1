From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add rsync to wrapper
Date: Thu, 17 Apr 2025 07:52:15 +0000
Message-ID: <399084.rc2048434574@nixpkgs.nixlore.dev>
In-Reply-To: <399084.rc2048426055@nixpkgs.nixlore.dev>
References: <399084@nixpkgs.nixlore.dev> <399084.rc2048426055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399084#discussion_r2048434574
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
> @@ -5,6 +5,9 @@
>    nix-update-script,
>    gitlab-ci-local,
>    testers,
> +  makeWrapper,

https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter.
