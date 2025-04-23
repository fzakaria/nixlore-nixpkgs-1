From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Wed, 23 Apr 2025 13:45:47 +0000
Message-ID: <401089.c2824363918@nixpkgs.nixlore.dev>
In-Reply-To: <401089@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#issuecomment-2824363918
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall Thanks for your review! Bisecting makes sense to ensure that each commit builds successfully — I've updated the commits accordingly.

There are still a few build failures that I'm working to address. Also, it looks like [gpupad has been broken for a while.](https://hydra.nixos.org/search?query=gpupad) (#401129)
