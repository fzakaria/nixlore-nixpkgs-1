From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: increase dbus timeout to 10s
Date: Sat, 01 Mar 2025 09:26:14 +0000
Message-ID: <385997.c2692091842@nixpkgs.nixlore.dev>
In-Reply-To: <385997@nixpkgs.nixlore.dev>
References: <385997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385997#issuecomment-2692091842
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @hakujin I suggest we try roll out this patch to our servers Monday using an overlay instead of switching back to perl. 

I'll then merge and backport to 24.11 if it solves the issue.
