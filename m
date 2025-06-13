From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.streaming-form-data: 1.13.0 -> 1.19.1
Date: Fri, 13 Jun 2025 00:15:46 +0000
Message-ID: <415656.rc2143914949@nixpkgs.nixlore.dev>
In-Reply-To: <415656.patch.ef8462dbca40@nixpkgs.nixlore.dev>
References: <415656@nixpkgs.nixlore.dev> <415656.patch.ef8462dbca40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415656#discussion_r2143914949
X-GitHub-Login: Sigmanificient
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

Unsure how much this affect the package
