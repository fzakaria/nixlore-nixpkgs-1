From: "alexstaeding" <alexstaeding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: ignore a failing test on aarch64-darwin for now
Date: Wed, 04 Jun 2025 15:46:36 +0000
Message-ID: <413916.c2940535818@nixpkgs.nixlore.dev>
In-Reply-To: <413916@nixpkgs.nixlore.dev>
References: <413916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413916#issuecomment-2940535818
X-GitHub-Login: alexstaeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a cursory read of the related issues, I'm not sure if ignoring tests will really solve this problem. If it's a more complicated bug, maybe it makes sense to revert to 0.9.10 while upstream works on a proper fix?

> There are two/three major issues on release 0.9.11 that broke libfaketime on macOS.

https://github.com/wolfcw/libfaketime/pull/497
