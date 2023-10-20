From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-file: init at 1.0.0
Date: Fri, 20 Oct 2023 01:22:49 +0000
Message-ID: <262046.rc1366330102@nixpkgs.nixlore.dev>
In-Reply-To: <262046.patch.86498a74a769@nixpkgs.nixlore.dev>
References: <262046@nixpkgs.nixlore.dev> <262046.patch.86498a74a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262046#discussion_r1366330102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/file.nix b/pkgs/tools/security/pass/extensions/file.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, pass, shellcheck }:

```suggestion
{ lib, stdenv, fetchFromGitHub }:
```
