From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_18: fix build with clang 16
Date: Sun, 29 Oct 2023 13:57:01 +0000
Message-ID: <263847.c1784121243@nixpkgs.nixlore.dev>
In-Reply-To: <263847@nixpkgs.nixlore.dev>
References: <263847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263847#issuecomment-1784121243
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I should also note that #264091 is an alternative that addresses the clang issue more generally. That PR would be my preferred solution to building with other clangs (rather than per-derivation manual overrides as necessary), but it would be understandable if it’s too much right now.~~

Edit: That PR is past the breaking changes deadline for LLVM, so this is the preferred one for 23.11.
