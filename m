From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 20 Mar 2025 16:36:24 +0000
Message-ID: <365057.c2741057180@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2741057180
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the size of this PR, complexity, available time, and other factors I think this should be fine as is. We always can work on improving this with additional work. This is something I very much would like to get into 25.05 so I can work on other work like reworking the CPU model support and going towards LLVM bootstrapping inside the stdenv.

I know @philiptaron mentioned he'll start a build up this weekend so we'll see what happens from that.
