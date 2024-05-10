From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix `testers.hasPkgConfigModules` version check
Date: Fri, 10 May 2024 11:21:10 +0000
Message-ID: <310535.c2104435040@nixpkgs.nixlore.dev>
In-Reply-To: <310535@nixpkgs.nixlore.dev>
References: <310535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310535#issuecomment-2104435040
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 you're right - that conditional never worked.
I've removed it, as the new conditional is sufficient.
