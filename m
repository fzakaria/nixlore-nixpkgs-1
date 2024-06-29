From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: unstable-2023-09-20 -> unstable-2024-06-28
Date: Sat, 29 Jun 2024 11:55:19 +0000
Message-ID: <323333.rc1659787241@nixpkgs.nixlore.dev>
In-Reply-To: <323333.patch.890324d9c7f9@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev> <323333.patch.890324d9c7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333#discussion_r1659787241
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -9,19 +9,20 @@
> [...]
> -    sha256 = "sha256-ztB3I/jrDSm1gKB1e5igivUVloq+YYhkshDlWg75NMA=";
> +    rev = "a599e3caa64c2e445358894fd050e16917f2ee42";
> +    sha256 = "sha256-5qg0/j1MgwHMOjySBY5cKuQqlqltV5cXcR/Ap6J9vys=";
>    };
>  
>    nativeBuildInputs = [
> -    python3.pkgs.setuptools-scm
> +    python3.pkgs.unittestCheckHook

please move this to `nativeCheckInputs`
