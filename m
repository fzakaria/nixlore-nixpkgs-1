From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 22:40:53 +0000
Message-ID: <300288.rc1545506585@nixpkgs.nixlore.dev>
In-Reply-To: <300288.patch.f47f68a7fb04@nixpkgs.nixlore.dev>
References: <300288@nixpkgs.nixlore.dev> <300288.patch.f47f68a7fb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300288#discussion_r1545506585
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -12,6 +12,7 @@
>  , MetalKit
>  
>  , config
> +, autoAddDriverRunpath

Isn't L49 going to pick up the `lib.warn` alias from `cudaPackages` once we actually deprecate it?
