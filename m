From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: not mounting images
Date: Tue, 14 May 2024 21:51:41 +0000
Message-ID: <311690.c2111197574@nixpkgs.nixlore.dev>
In-Reply-To: <311690@nixpkgs.nixlore.dev>
References: <311690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311690#issuecomment-2111197574
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think updating the userland programs to use `wrapGAppsHook` and `wrapGAppsNoGuiHook` respectively, should resolve the issue.
