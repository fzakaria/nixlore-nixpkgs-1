From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: use pkgs.autoAddDriverRunpath
Date: Sun, 31 Mar 2024 17:18:05 +0000
Message-ID: <300288.rc1545746079@nixpkgs.nixlore.dev>
In-Reply-To: <300288.rc1545506585@nixpkgs.nixlore.dev>
References: <300288@nixpkgs.nixlore.dev> <300288.rc1545506585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300288#discussion_r1545746079
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -12,6 +12,7 @@
>  , MetalKit
>  
>  , config
> +, autoAddDriverRunpath

I guess from a user's perspective, they will get eval warning from https://github.com/NixOS/nixpkgs/pull/300321
