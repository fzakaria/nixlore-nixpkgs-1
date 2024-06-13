From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amdvlk: `hardware.amdgpu.amdvlk` -> `hardware.amdvlk`
Date: Thu, 13 Jun 2024 13:10:34 +0000
Message-ID: <319555.c2165627863@nixpkgs.nixlore.dev>
In-Reply-To: <319555@nixpkgs.nixlore.dev>
References: <319555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319555#issuecomment-2165627863
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I specifically named it as a submodule of `amdgpu` as I plan to add new modules under the family. And really, let's be real, there wouldn't be any `amdvlk` driver without `amdgpu`.

`hardware.nvidia` in nixpkgs is pretty much complete while `hardware.amdgpu` did not exist, until now. This would have been solved in future one way or another. And this collision would have occurred anyway, since nixos-hardware is not versioned. 

I'd recommend closing this and going down the backporting and removing duplicate (from nixos-hardware) route. Keeping both module is not sustainable.
