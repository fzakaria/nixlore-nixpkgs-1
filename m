From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sun, 17 Nov 2024 15:21:52 +0000
Message-ID: <354969.c2481314290@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#issuecomment-2481314290
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mastoca Did you add an overlay to override the `cudaPackages` in the ollama package? If that's the case, I'm not sure if it's necessary to debug it within this PR, might be better to address it in a separate issue.

@kaleocheng yea, I'm not sure either. For context, I use an ollama-flake to do most of my testing so I just replaced the inputs & occurrences (regex'd) in the nix file instead of an overlay/override. The only thing I was trying to point out was I'm not sure how the dependencies would resolve if we left gcc12 as an input when trying to build on cuda 11. how did you test cuda 11?

EDIT: I'm testing 0.4.2 for cuda 12... updated just the hashes and it built just fine.
