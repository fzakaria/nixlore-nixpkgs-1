From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Fri, 01 Nov 2024 15:26:36 +0000
Message-ID: <352621.c2452068473@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2452068473
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy So, I updated to use the patch file strategy to make it clearer what the end file looks like. What i'm trying to double check though, is something I see in the build logs for the patching we're doing to get the SA to build and load. 

>ld: warning: object file built with an incompatible arm64e ABI: '/private/tmp/nix-build-yabai-7.1.5.drv-0/loader-49f623.o'
>error: derivation '/nix/store/jp2954fyn57nfk7qk5zgc4frl4x9gq76-yabai-7.1.5.drv' may not be deterministic: output '/nix/store/3njvk50dqnhkj3hfl709iz97ksa4jlza-yabai-7.1.5' differs
