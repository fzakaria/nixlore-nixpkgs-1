From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 01:29:17 +0000
Message-ID: <308097.c2365403080@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2365403080
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LuNeder Ok so here's basically what I found: 20.8.1 on Desktop actually works with 20.11.0 (on the headset, which is really strange, it shouldn't work like that 😕 ); but any of 20.11.0 completely breaks, saying that `Failed to transfer Vulkan image to CUDA frame Generic error in an external library` error. Neither version results in SteamVR crashing, but results in a black screen on the headset (SteamVR still streaming and it shows the preview tracking properly).
> 
> Quick edit: It MAY be related because my desktop's running a Nvidia GPU (RTX 2060 with the closed source modules) along with Wayland, so I do have encoder issues just in general because of this setup.

Its the same with open source modules on Wayland for me (I haven't got an X11 desktop to test with), I used 20.8.1 based off your setup a while back and it worked fine but 20.11.0 has those cuda frame issues and shows no headset display; Could this be an NVIDIA driver issue? I'm using 560.35.03 on a RTX 3090.
