From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: cherry-pick fix for gcc13 ICE on powerpc64
Date: Sun, 21 Jan 2024 13:37:49 +0000
Message-ID: <279216.c1902632318@nixpkgs.nixlore.dev>
In-Reply-To: <279216@nixpkgs.nixlore.dev>
References: <279216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279216#issuecomment-1902632318
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc13 has landed on `master`, so this is now blocking builds on powerpc64le.

I intend to merge this soon unless somebody objects.
