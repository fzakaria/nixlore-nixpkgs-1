From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Sat, 03 Aug 2024 12:44:14 +0000
Message-ID: <331717.c2266701634@nixpkgs.nixlore.dev>
In-Reply-To: <331717@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#issuecomment-2266701634
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is precisely why I was glad someone approved my patches for 6.10 ZFS unstable support. OpenZFS moves quickly to support new kernel, but very slow to add new features & cut releases. Hopefully the latest staging + those patches for basic kernel support can help folks that want or need to be on a kernel beyond LTS.
