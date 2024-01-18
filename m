From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: Add CUDA support
Date: Thu, 18 Jan 2024 10:51:54 +0000
Message-ID: <281329.rc1457268376@nixpkgs.nixlore.dev>
In-Reply-To: <281329.rc1455165188@nixpkgs.nixlore.dev>
References: <281329@nixpkgs.nixlore.dev> <281329.rc1455165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281329#discussion_r1457268376
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -9,16 +9,26 @@
>  , CoreML
>  , CoreVideo
>  , MetalKit
> +
> +, config

Without `config`, I have `error: undefined variable 'config'` because of the `config.cudaSupport` of the next line.
