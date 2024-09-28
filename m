From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Sat, 28 Sep 2024 10:55:22 +0000
Message-ID: <344580.c2380601736@nixpkgs.nixlore.dev>
In-Reply-To: <344580@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#issuecomment-2380601736
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now: I was mistaking icons changing in the top panel for the actual icon theme changing. The app is slower after your changes because it's actually doing the right thing.

So never mind my previous message: the patch looks good.
