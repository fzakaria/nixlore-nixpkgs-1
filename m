From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sat, 21 Sep 2024 21:09:43 +0000
Message-ID: <308097.c2365321294@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2365321294
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuNeder Ok so here's basically what I found:
20.8.1 on Desktop actually works with 20.11.0 (on the headset, which is really strange, it shouldn't work like that 😕 ); but any of 20.11.0 completely breaks, saying that `Failed to transfer Vulkan image to CUDA frame Generic error in an external library` error. Neither version results in SteamVR crashing, but results in a black screen on the headset (SteamVR still streaming and it shows the preview tracking properly).

Quick edit: It MAY be related because my desktop's running a Nvidia GPU (RTX 2060 with the closed source modules) along with Wayland, so I do have encoder issues just in general because of this setup.
