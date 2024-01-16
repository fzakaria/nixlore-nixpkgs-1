From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: build with openexr 3
Date: Tue, 16 Jan 2024 10:28:37 +0000
Message-ID: <279949.c1893465450@nixpkgs.nixlore.dev>
In-Reply-To: <279949@nixpkgs.nixlore.dev>
References: <279949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279949#issuecomment-1893465450
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly I'm really confused about what order you want all these PRs reviewed in.

I agree it's very chaotic, I still don't have a really clear idea on what the dependencies are for upgrading this dependency. Like upgrading the dependency in openvdb will require it to be updated in openimageio too, or else blender won't build.

So my methodology is to just throw things at the wall and see what sticks. If any of these PRs can be reviewed as not breaking anything, it should be merged, in any order.
