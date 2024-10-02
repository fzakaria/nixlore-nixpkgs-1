From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Wed, 02 Oct 2024 12:21:52 +0000
Message-ID: <345659.c2388509080@nixpkgs.nixlore.dev>
In-Reply-To: <345659@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#issuecomment-2388509080
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the only part of this that breaks macOS is the shared library changes? Could we just drop that for now, or do you need it? It should be easy to adapt to macOS, though.
