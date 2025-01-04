From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Sat, 04 Jan 2025 18:23:11 +0000
Message-ID: <354855.c2571375246@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2571375246
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can apply for an account on the [Darwin community builder](https://nix-community.org/community-builder/) to test builds. Or I’m happy to run builds for you if prompted :) I think a lot of the Darwin issues right now are just LLVM 19, though (like when I ran `nixpkgs-review` and everything was just broken).

I think we should just bump as high as we can. There’s (a bit under) six months until the release and all the packages in https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2503680771 are currently failing to build on Hydra anyway. There’s time for upstreams to adapt to the new versions, or someone to patch them, or for us to re‐introduce the old version for ZHF if necessary.

There’s also https://github.com/NixOS/nixpkgs/pull/370734.
