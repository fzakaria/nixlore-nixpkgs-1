From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 23:34:50 +0000
Message-ID: <323147.rc1666107940@nixpkgs.nixlore.dev>
In-Reply-To: <323147.patch.2582c01cfaba@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev> <323147.patch.2582c01cfaba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#discussion_r1666107940
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchFromGitLab

Needed to skip the failing test (see suggestion below)
```suggestion
, stdenv
, fetchFromGitLab
```
