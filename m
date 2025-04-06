From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_freebsd:_14.1_=E2=86=92_14.2?=
Date: Sun, 06 Apr 2025 18:45:46 +0000
Message-ID: <396624.rc2030228896@nixpkgs.nixlore.dev>
In-Reply-To: <396624.patch.523f8192dccb@nixpkgs.nixlore.dev>
References: <396624@nixpkgs.nixlore.dev> <396624.patch.523f8192dccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396624#discussion_r2030228896
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/jail-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/jail-use-path.patch
> @@ -1,8 +1,5 @@
> -In a NixOS-like system, it doesn't make sense to hardcode these absolute paths.
> -They even already use execvp!
> -

We should restore this comment and any others like it
