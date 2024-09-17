From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Tue, 17 Sep 2024 23:13:03 +0000
Message-ID: <308097.c2357137516@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2357137516
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, there are Error dialogues:
> 
> * `Encoder:`
> * `Encoder: -> CUDA_ERROR_INVALID_VALUE: invalid argument
> * `An error has occurred.`
> * `error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library`
> 
> Also, the Headset stays black, but the Head-tracking and controller tracking works (the 2D-preview window shows head movement and the Controllers). I already tried to set the launch option as described in the ALVR troubleshooting wiki page.
> 
> I'm using an Nvidia card (RTX 1660) and a Meta Quest 2. Did anyone else manage to get it to run on an Nvidia GPU?

Do you have software encoding turned on? That’s the only way we’ve managed to get it to work on nvidia for now  
Also note that the latest commit doesn’t work at all for me on nvidia, as I mentioned I need to go back to f980f41 in order for it to work.
