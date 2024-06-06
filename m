From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyssa: init at 0-unstable-2024-06-01
Date: Thu, 06 Jun 2024 19:28:35 +0000
Message-ID: <317793.rc1630112254@nixpkgs.nixlore.dev>
In-Reply-To: <317793.patch.55a075d9a613@nixpkgs.nixlore.dev>
References: <317793@nixpkgs.nixlore.dev> <317793.patch.55a075d9a613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317793#discussion_r1630112254
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyssa/package.nix b/pkgs/by-name/ly/lyssa/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  glfw,
> +  exiftool,
> +  stb,
> +  libGL
> +}:
> +stdenv.mkDerivation {
> +  name = "lyssa";
> +  version = "unstable-2024-06-01";

```suggestion
  version = "unstable-2024-06-01";

```
