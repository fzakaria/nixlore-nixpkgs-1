From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: apply ruff check suggestions
Date: Fri, 22 Nov 2024 15:23:19 +0000
Message-ID: <358150.rc1854098596@nixpkgs.nixlore.dev>
In-Reply-To: <358150.patch.172a35f8ce8d@nixpkgs.nixlore.dev>
References: <358150@nixpkgs.nixlore.dev> <358150.patch.172a35f8ce8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358150#discussion_r1854098596
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/pyproject.toml b/nixos/lib/test-driver/pyproject.toml
> @@ -35,11 +35,6 @@ ignore_missing_imports = true
>  module = "junit_xml.*"
>  ignore_missing_imports = true
>  
> -[tool.black]
> -line-length = 88
> -target-version = ['py39']

`ruff` defaults to 3.8 until v0.8.0 which defaults to 3.9: should we perhaps be explicit about which version to use?
