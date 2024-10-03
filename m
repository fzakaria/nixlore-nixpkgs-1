From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.20.1 -> 2.21.1
Date: Thu, 03 Oct 2024 08:27:12 +0000
Message-ID: <346080.rc1785832556@nixpkgs.nixlore.dev>
In-Reply-To: <346080.patch.a3b838beddab@nixpkgs.nixlore.dev>
References: <346080@nixpkgs.nixlore.dev> <346080.patch.a3b838beddab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346080#discussion_r1785832556
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -147,8 +147,8 @@ let
> [...]
>            owner = "ggerganov";
>            repo = "llama.cpp";
> -          rev = "fc54ef0d1c138133a01933296d50a36a1ab64735";
> -          hash = "sha256-o87EhrA2Oa98pwyb6GSUgwERY0/GWJiX7kvlxDv4zb4=";
> +          rev = "70392f1f81470607ba3afef04aa56c9f65587664";
> +          hash = "sha256-PgdH3Q4lM45a7aLeN/19i0Ld4NuTfzh/caYOSdooFao=";
>            fetchSubmodules = true;
>          };

Question: can't we use the existing `llama.cpp` derivation ?
