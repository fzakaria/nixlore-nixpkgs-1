From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pahole: 1.26 -> 1.27
Date: Sat, 15 Jun 2024 00:14:03 +0000
Message-ID: <319160.c2168959241@nixpkgs.nixlore.dev>
In-Reply-To: <319160@nixpkgs.nixlore.dev>
References: <319160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319160#issuecomment-2168959241
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this apparently introduces a regression in linux builds with clang with LTO enabled:
- https://lkml.kernel.org/r/20240613214019.GA1423015@thelio-3990X
- https://github.com/acmel/dwarves/issues/53

I don't think we actively do that, but on the other hand there's no strict hurry to merge this either, so let's put this on hold until that is fixed
