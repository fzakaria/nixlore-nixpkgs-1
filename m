From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 18:17:20 +0000
Message-ID: <406668.c2877525846@nixpkgs.nixlore.dev>
In-Reply-To: <406668@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#issuecomment-2877525846
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package is marked as broken or is on an unsupported platform, should we expect arbitrary attributes of that package to evaluate?

I don't think so -- there are plenty of packages in-tree that fail to eval under those two cases.

FWIW: my CI work (which I expect to PR some time today) catches the issue that #406207 fixed, but not this one, because it has no supported platforms.
