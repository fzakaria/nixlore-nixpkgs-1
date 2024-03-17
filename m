From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation.nix: Fix checkMetaRecursively
Date: Sun, 17 Mar 2024 18:31:20 +0000
Message-ID: <296723.c2002567395@nixpkgs.nixlore.dev>
In-Reply-To: <296723@nixpkgs.nixlore.dev>
References: <296723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296723#issuecomment-2002567395
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx thank you for tracing back the error. Your reproducer didn't fail when I tried it, which I don't quite understand, but the fix seems simple enough.
