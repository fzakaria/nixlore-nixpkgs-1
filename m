From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libassuan: 2.5.7 -> 3.0.2
Date: Sun, 15 Dec 2024 14:35:09 +0000
Message-ID: <364132.c2543897204@nixpkgs.nixlore.dev>
In-Reply-To: <364132@nixpkgs.nixlore.dev>
References: <364132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364132#issuecomment-2543897204
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinentry_mac needs an updated `libassuan.m4` from libassuan to properly detect libassuan 3 as supporting the v2 API. I pushed a commit to the branch with the fix.
