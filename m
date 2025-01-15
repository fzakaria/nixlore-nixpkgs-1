From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Wed, 15 Jan 2025 01:53:28 +0000
Message-ID: <369988.c2591468600@nixpkgs.nixlore.dev>
In-Reply-To: <369988@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#issuecomment-2591468600
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m setting this to draft for now. ld64 954.16 was released today. I have it building, but I need to land the libtapi update first. The updated libtapi files that this derivation copies are more compatible with LLVM 19, requiring fewer changes, but it means the patch in this PR no longer applies.
