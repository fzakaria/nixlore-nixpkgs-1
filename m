From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-01-29
Date: Mon, 29 Jan 2024 17:11:01 +0000
Message-ID: <284724.c1915193114@nixpkgs.nixlore.dev>
In-Reply-To: <284724@nixpkgs.nixlore.dev>
References: <284724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284724#issuecomment-1915193114
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Next stable ZFS 2.1.x and 2.2.x will support it. ([openzfs/zfs#15761](https://github.com/openzfs/zfs/pull/15761), [openzfs/zfs#15748](https://github.com/openzfs/zfs/pull/15748)), so given that I'm inclined to wait a little bit.

This gives only the support for the aarch64 SIMD operations, there's a bunch of work to do for 6.7 because of various changes in the API: here's a public list of patches for it https://github.com/NixOS/nixpkgs/pull/271703.
