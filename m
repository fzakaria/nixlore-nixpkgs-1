From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 19 Aug 2024 14:01:04 +0000
Message-ID: <273012.c2296655422@nixpkgs.nixlore.dev>
In-Reply-To: <273012@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#issuecomment-2296655422
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It mostly depends on what we want to do. Unless the source releases are being moved to by-name in the refactor there's no harm in having the 10.13 source builds.
However, since we'll be moving stdenv to the SDK, be that 10.12, 10.13 or more recent, there's not much use to them as-is I think. The interesting work going forward would be seeing what parts of the SDK we can build and overlay, creating a partially from-source frankenSDK.
