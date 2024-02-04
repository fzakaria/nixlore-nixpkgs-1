From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Sun, 04 Feb 2024 16:27:01 +0000
Message-ID: <270691.c1925819112@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1925819112
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s failing because libplacebo is conditioned on Vulkan support in the derivation, but the build requires it regardless. It needs to be added unconditionally to mpv’s build inputs. (Whether to enable Vulkan by default on Darwin is a separate question. It appears to work, but I don’t know what upstream expects or requires from it on Darwin.)

Libplacebo supports vulkan on darwin through: [MoltenVK](https://github.com/KhronosGroup/MoltenVK) 
https://code.videolan.org/videolan/libplacebo#hardware-requirements
