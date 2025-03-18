From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Tue, 18 Mar 2025 16:16:08 +0000
Message-ID: <390996.rc2001435955@nixpkgs.nixlore.dev>
In-Reply-To: <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev> <390996.patch.deff22bcc8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#discussion_r2001435955
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/errors.py b/nixos/lib/test-driver/src/test_driver/errors.py
> @@ -0,0 +1,13 @@
> +from unittest import TestCase
> +

can you please add comments/docstrings to describe what these errors semantically mean? I don't understand what a NixOS error shall be
