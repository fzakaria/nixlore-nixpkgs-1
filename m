From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: fix cross for different bit depths between build and host
Date: Sat, 10 May 2025 08:35:21 +0000
Message-ID: <405818.c2868633117@nixpkgs.nixlore.dev>
In-Reply-To: <405818@nixpkgs.nixlore.dev>
References: <405818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405818#issuecomment-2868633117
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed building a gnu32 host from a aarch64 build does fail too without this patch. So this does seem to be the proper fix.
