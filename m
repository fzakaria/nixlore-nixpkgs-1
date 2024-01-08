From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.5 -> 3.13.19
Date: Mon, 08 Jan 2024 12:52:28 +0000
Message-ID: <271422.c1880951009@nixpkgs.nixlore.dev>
In-Reply-To: <271422@nixpkgs.nixlore.dev>
References: <271422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271422#issuecomment-1880951009
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I do see that in my derivation outputs but I'm not seeing it anywhere else in my filesystem besides nixstore (which may be expected). I for example can't seem to get VK_LOADER logs to tell me anything about it invoking with `env VK_LOADER_DEBUG=error,warn,info ENABLE_HDR_WSI=1 ENABLE_GAMESCOPE_WSI=1 gamescope --hdr-enabled -- env QML2_IMPORT_PATH="" moonlight`

Here's a gist of the logs https://gist.github.com/anthr76/6d4b3abff90118d6b90bc0b1974bbe36

I don't see any mention of VkLayer_FROG_gamescope_wsi.

Thanks a lot for your help
