From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Mon, 13 May 2024 11:12:18 +0000
Message-ID: <310664.c2107297241@nixpkgs.nixlore.dev>
In-Reply-To: <310664@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#issuecomment-2107297241
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe 0.81.0 [includes support](https://dosbox-staging.github.io/releases/release-notes/0.81.0/#supercharged-image-and-video-capturing) for using `zlib-ng` during video capture for improved performance, so that should probably be included as a dependency now.
