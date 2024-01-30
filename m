From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failure after 0dfe2e9
Date: Tue, 30 Jan 2024 21:18:05 +0000
Message-ID: <284403.c1917910674@nixpkgs.nixlore.dev>
In-Reply-To: <284403@nixpkgs.nixlore.dev>
References: <284403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284403#issuecomment-1917910674
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the kernel RIP was actually a bug that was exposed by the missing firmware:

https://lists.freedesktop.org/archives/amd-gfx/2024-January/103874.html

It should have just failed to load, but not crashed.
