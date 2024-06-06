From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsLinux: set crossSystem instead of localSystem
Date: Thu, 06 Jun 2024 14:48:43 +0000
Message-ID: <317651.c2152732519@nixpkgs.nixlore.dev>
In-Reply-To: <317651@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651#issuecomment-2152732519
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see #293573. That still seems like a really weird and niche use case to me — I mean, it already requires linux builder, so why not run tests there? Instead, I think we should be able to cross-compile NixOS from macOS with some effort.
