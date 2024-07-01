From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Mon, 01 Jul 2024 08:40:27 +0000
Message-ID: <323617.c2199571212@nixpkgs.nixlore.dev>
In-Reply-To: <323617@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#issuecomment-2199571212
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like you also noticed that I forgot the ldflags and tags from the go package, thanks for adding those.

Yeah, I wonder how you got it to work without them...

>  (Those may be better to put in a separate commit though...)

Right.
I saw that you had created multiple PR to solve issues with the package (#317802, #317312, #313638), and I wonder if you don't want to fix the missing flags as part of these...
