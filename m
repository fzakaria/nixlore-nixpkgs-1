From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Fri, 17 May 2024 23:53:50 +0000
Message-ID: <310343.rc1605618561@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1604011494@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1604011494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1605618561
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, stdenv
> +, unzip
> +, jdk
> +, gradle
> +, ghidra

Okay, I was able to confirm (by checking `ghidra.pname`) that the correct package arrives in the extension builds and the builder.
