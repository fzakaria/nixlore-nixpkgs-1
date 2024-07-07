From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sun, 07 Jul 2024 00:24:36 +0000
Message-ID: <324183.c2212065990@nixpkgs.nixlore.dev>
In-Reply-To: <324183@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#issuecomment-2212065990
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just curious if all of these are necessary for the app, because its a lot of files and its increasing closure size. If it can be trimmed down that'd be awesome.

EDIT: https://aur.archlinux.org/packages/avdump3-bin AUR doesnt seem to copy all of them, could mean they aren't necessarily required in the closure?
