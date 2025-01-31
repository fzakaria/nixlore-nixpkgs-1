From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pypdfium2: Fix incorrect hash
Date: Fri, 31 Jan 2025 01:01:58 +0000
Message-ID: <378156.rc1936518657@nixpkgs.nixlore.dev>
In-Reply-To: <378156.patch.a01e54b03e47@nixpkgs.nixlore.dev>
References: <378156@nixpkgs.nixlore.dev> <378156.patch.a01e54b03e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378156#discussion_r1936518657
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -9,15 +9,14 @@
> [...]
>  
>  let
>    pdfiumVersion = "${pdfium-binaries.version}";
>  
>    headers = fetchurl {
>      url = "https://pdfium.googlesource.com/pdfium/+archive/refs/heads/chromium/${pdfiumVersion}/public.tar.gz";
> -    hash = "sha256-vKfs4Jd8LEtA3aTI+DcJMS0VOErq1IR1eThnMlxiER0=";
> +    hash = "sha256-RJOhv9v/uI8jYh0hoM7FxGu2lcVV+7BjLkiZW0eX4hk=";

This isn't even the hash obtained in https://github.com/NixOS/nixpkgs/issues/378154.
