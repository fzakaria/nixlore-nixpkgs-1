From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 5.1.4 -> 5.1.5
Date: Sat, 21 Dec 2024 17:43:15 +0000
Message-ID: <365684.c2558184815@nixpkgs.nixlore.dev>
In-Reply-To: <365684@nixpkgs.nixlore.dev>
References: <365684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365684#issuecomment-2558184815
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah, the tests would need to be ran locally
> 
> generally nixpkgs is pretty strict about marking insecure packages... consider it extra motivation to get things patched ASAP 😅

Tested that it works.

Added the line. Though, these two won't be patched in NixOS stable anytime soon since only Redmine 6.0 fixes them, which is inappropriate to backport.
