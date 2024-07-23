From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add option for `HSA_OVERRIDE_GFX_VERSION`
Date: Tue, 23 Jul 2024 18:43:32 +0000
Message-ID: <321664.c2245982156@nixpkgs.nixlore.dev>
In-Reply-To: <321664@nixpkgs.nixlore.dev>
References: <321664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321664#issuecomment-2245982156
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI - I think this may have broken existing users that set environmentVariables.HSA_OVERRIDE_GFX_VERSION since this now overwrites that value rather than defaulting to what the user had already set.

I believe using mkMerge will work correctly, but I'll need to do some testing. I'll try to get a PR tonight if I have time, but anyone else can feel free to fix this sooner.
