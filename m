From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Tue, 12 Mar 2024 00:40:58 +0000
Message-ID: <294516.c1989702402@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1989702402
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I'm currently trying to create a proper `xmlstarlet`-based setup hook. The current name is `patchAntBuildfileTimestampsHook`, which is a bit too verbose for my liking. We could also add this hook as a passthru of `ant` so it can be used as `ant.patchBuildfileTimestampsHook` (this is not much shorter, but this way we don't have to include it in the package input list), or we could even have it as a hook that is included by default when using `ant`.

I'd appreciate some feedback about what the name could be or if we could just have this enabled by default when using `ant`.

Another shorter name could be just `patchAntTimestampsHook` or `ant.patchTimestampsHook`
