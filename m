From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: Add CUDA support
Date: Wed, 17 Jan 2024 10:17:53 +0000
Message-ID: <281329.rc1455165188@nixpkgs.nixlore.dev>
In-Reply-To: <281329.patch.8056651a28b8@nixpkgs.nixlore.dev>
References: <281329@nixpkgs.nixlore.dev> <281329.patch.8056651a28b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281329#discussion_r1455165188
X-GitHub-Login: hughobrien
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

```suggestion
```
