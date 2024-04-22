From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 18:50:51 +0000
Message-ID: <305920.c2070635275@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2070635275
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried cherry-picking it, but it seems like the corresponding binary cache hasn't been built so I would need to build 99 derivations 😅 I guess I'll just wait in the meantime while I upstream the code and see if I can get some feedback from AMD folks.

@GZGavinZhao @ulrikstrid what do you think about https://github.com/NixOS/nixpkgs/issues/305641#issuecomment-2070604266 to get away from that CMake issue?
Please feel free to weigh in on if and how we should address those build failures in general.
