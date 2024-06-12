From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix CVE-2024-37051
Date: Wed, 12 Jun 2024 13:20:58 +0000
Message-ID: <319290.rc1636454681@nixpkgs.nixlore.dev>
In-Reply-To: <319290.patch.72e22fd9f4ea@nixpkgs.nixlore.dev>
References: <319290@nixpkgs.nixlore.dev> <319290.patch.72e22fd9f4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319290#discussion_r1636454681
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
> @@ -166,91 +166,91 @@
> [...]
>        "update-channel": "MPS RELEASE",
>        "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
> -      "version": "2023.3",
> +      "version": "2023.3.1",
>        "sha256": "7f40c6a9b29e17e29fd2acb2e0d1d31d3353e28fce31a479dd81dd1b66c1fa8c",
> -      "url": "https://download.jetbrains.com/mps/2023.3/MPS-2023.3.tar.gz",
> -      "build_number": "233.13135.979"
> +      "url": "https://download.jetbrains.com/mps/2023.3.1/MPS-2023.3.1.tar.gz",

Mps fails to download for me. The correct url is `https://download.jetbrains.com/mps/2023.3/MPS-2023.3.1.tar.gz`

For some reason it's not available under the 2023.3.1 folder :/
