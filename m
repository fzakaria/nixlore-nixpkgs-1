From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 10:35:01 +0000
Message-ID: <331014.c2258030154@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2258030154
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, each newly added kernel causes an increased maintenance effort, especially if it's from a different vendor/upstream.

> will let us test the upcoming changes

I don't think this is sufficient to warrant the inclusion into a Linux distribution.
The bcachefs testing kernel was constantly broken and a pain to maintain for example.

> prepare for the actual release

Is there really much to do?
I'd expect at most a change in the kernel config and I don't see that much of an effort here.

In other words, second maintainer of the Linux kernel in nixpkgs :-1:ing this, hence I'd be in favor of closing this.
