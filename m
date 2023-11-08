From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: unstable-2023-03-02 -> unstable-2023-11-01
Date: Wed, 08 Nov 2023 07:50:46 +0000
Message-ID: <266189.rc1386142274@nixpkgs.nixlore.dev>
In-Reply-To: <266189.patch.39f28a872eba@nixpkgs.nixlore.dev>
References: <266189@nixpkgs.nixlore.dev> <266189.patch.39f28a872eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266189#discussion_r1386142274
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/starlark/default.nix b/pkgs/development/interpreters/starlark/default.nix
> @@ -1,16 +1,16 @@
>  { lib, fetchFromGitHub, buildGoModule }:
>  buildGoModule rec {
>    pname = "starlark";
> -  version = "unstable-2023-03-02";
> +  version = "unstable-2023-11-1";

```suggestion
  version = "unstable-2023-11-01";
```
