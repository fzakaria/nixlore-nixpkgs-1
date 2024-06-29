From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] miracle-wm: init at 0.3.0
Date: Sat, 29 Jun 2024 09:34:33 +0000
Message-ID: <318815.c2198068395@nixpkgs.nixlore.dev>
In-Reply-To: <318815@nixpkgs.nixlore.dev>
References: <318815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318815#issuecomment-2198068395
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it makes sense to go through the process of an entire staging cycle for this. Considering how frequent mesa releases are, maybe we should just ask them for a backport to 24.1 (in case that's not already being backported, iunno how they handle such things) and wait for the next bump to get the usual merge into staging?

Edit: Waiting for 5a56b5dfb19b1b2db9360a3bc1dd98c7cc42b331 to make it to master.
