From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 27 Apr 2024 06:05:31 +0000
Message-ID: <270372.c2080380142@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2080380142
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, would it make sense to have an `-unfree` variant in nixpkgs with rar support? Otherwise users would have to overlay the package to enable this.

I don't know what the norm is, but I'd be happy to do so. Seems better than randomly failing to install mods.

Do you know of any example packages which do this? I'd want to reuse all the code from the free version in the unfree version, without duplication.

And thank you heaps for testing!
