From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdparanoia: fix darwin
Date: Mon, 28 Oct 2024 16:41:45 +0000
Message-ID: <351832.c2442098636@nixpkgs.nixlore.dev>
In-Reply-To: <351832@nixpkgs.nixlore.dev>
References: <351832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351832#issuecomment-2442098636
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fixes are already present in the other patches in https://github.com/macports/macports-ports/tree/1d910ed869956e0ec5942d42b6bc2a08f01cbe32/audio/cdparanoia/files. One of the patches we already apply has been updated to fix a buffer overrun, too. Probably we should just update the patch that’s already there and add the others (series ordering is in https://github.com/macports/macports-ports/blob/1d910ed869956e0ec5942d42b6bc2a08f01cbe32/audio/cdparanoia/Portfile#L45-L49 if relevant).
