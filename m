From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 08:53:39 +0000
Message-ID: <354119.rc1841803103@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.9c45d115d85f@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.9c45d115d85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1841803103
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +flutter.buildFlutterApplication rec {
> +  pname = "saber";
> +  version = "0.25.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "saber-notes";
> +    repo = "saber";
> +    rev = "v${version}";

Prefer prefixing tags with `refs/tags/` in order to avoid ambiguities with branches (see #162454)
