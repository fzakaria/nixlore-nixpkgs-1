From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Wed, 02 Oct 2024 09:06:18 +0000
Message-ID: <345659.c2387983576@nixpkgs.nixlore.dev>
In-Reply-To: <345659@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#issuecomment-2387983576
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @NixOS/darwin-maintainers,

I've changed the value of `meta.platforms` from `lib.platforms.all` to `lib.platforms.linux`. Enabling proper MacOS support would imply rewriting a bunch of patches, and I don't have the energy or time to do it now.

Is it OK for you to change that value?
