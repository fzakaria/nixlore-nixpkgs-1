From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot2 can't run with various memory allocators that aren't libc
Date: Wed, 22 May 2024 21:41:34 +0000
Message-ID: <313721.c2125804933@nixpkgs.nixlore.dev>
In-Reply-To: <313721@nixpkgs.nixlore.dev>
References: <313721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313721#issuecomment-2125804933
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the description for `environment.memoryAllocator.provider`:

> Selecting an alternative allocator (i.e., anything other than `libc`) may result in instability, data loss, and/or service failure.

In any case, there's nothing to be done in nixpkgs.
