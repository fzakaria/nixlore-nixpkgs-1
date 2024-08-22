From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jaxlib: fetchAttrs reproducibility
Date: Thu, 22 Aug 2024 12:34:49 +0000
Message-ID: <323681.c2304560934@nixpkgs.nixlore.dev>
In-Reply-To: <323681@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681#issuecomment-2304560934
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I can't immediately see what is the real error in https://hydra.nixos.org/build/269853893/nixlog/3, but if it's the `$bazelOut/external/go_sdk/versions.json"` again, we should maybe just reapply `postPatch` regardless of other changes?
