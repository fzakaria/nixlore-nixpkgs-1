From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 04 Aug 2024 15:57:08 +0000
Message-ID: <308097.c2267589097@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2267589097
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI [20.9.1](https://github.com/alvr-org/ALVR/releases/tag/v20.9.1) was recently released, including proper(-er?) Pipewire support.

I just tried out the Nixpkgs version (20.6.1) on my Quest 2 and after some workarounds such as the one mentioned in https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2211817879 and manually wiring up the audio it seems to work okay. Would be awesome to get an up-to-date version in. I could lend a hand with testing the built-from-source derivation, but my setup is very similar to NovaViper's (Quest 2, NVIDIA dGPU).
