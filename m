From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: add kernelModule.patches option
Date: Thu, 10 Jul 2025 17:54:41 +0000
Message-ID: <419624.r3006723662@nixpkgs.nixlore.dev>
In-Reply-To: <419624@nixpkgs.nixlore.dev>
References: <419624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419624#pullrequestreview-3006723662
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This can already be done by patching the kernel source-tree and is a bad precedence: are we adding convenice options for each kernel module somebody needs to patch now?

Given the maintenance cost for no real gain, it's a :-1:  from me.
