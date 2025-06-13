From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.streaming-form-data: 1.13.0 -> 1.19.1
Date: Fri, 13 Jun 2025 08:10:37 +0000
Message-ID: <415656.rc2144453420@nixpkgs.nixlore.dev>
In-Reply-To: <415656.rc2143914949@nixpkgs.nixlore.dev>
References: <415656@nixpkgs.nixlore.dev> <415656.rc2143914949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415656#discussion_r2144453420
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streaming-form-data/drop-smart-open.patch b/pkgs/development/python-modules/streaming-form-data/drop-smart-open.patch
> @@ -1,36 +1,49 @@
> [...]
> -     def __init__(self, file_path, mode, transport_params=None, **kwargs):
> + class BaseTarget:
> +@@ -313,6 +312,7 @@ class SmartOpenTarget(BaseTarget):
> +             mode:
> +                 The mode in which the file should be opened
> +         """
>  +        raise Exception("Nixpkgs: disabled")
> +

See the comment [here](https://github.com/NixOS/nixpkgs/pull/415656/files#diff-c62f2677b6c9713b03a00bed5154721323368c3ffc404943c02ea9e2b97c9c67L24-L27). I only adjusted the patch to cleanly apply to the latest upstream version.
