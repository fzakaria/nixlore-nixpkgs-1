From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable vulkan support
Date: Mon, 03 Feb 2025 20:54:39 +0000
Message-ID: <350091.c2632053091@nixpkgs.nixlore.dev>
In-Reply-To: <350091@nixpkgs.nixlore.dev>
References: <350091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350091#issuecomment-2632053091
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now, this can be used by installing `python3Packages.torchWithVulkan`.

I notice that arch has had pytorch vulkan enabled since 1.3.1 Is there a known issue with vulkan support, or just being careful with enabling it by default?

Ref: https://gitlab.archlinux.org/archlinux/packaging/packages/python-pytorch/-/commit/ca50d3f98963a6c704a43015d83b7ff64377c61e
