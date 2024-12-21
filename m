From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uinput: set a static GID for the uinput group
Date: Sat, 21 Dec 2024 01:58:32 +0000
Message-ID: <333762.c2557948780@nixpkgs.nixlore.dev>
In-Reply-To: <333762@nixpkgs.nixlore.dev>
References: <333762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333762#issuecomment-2557948780
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for one thing, by switching *from* a non-static ID *to* a static ID, we're now causing every existing system with uinput enabled to emit the warning from the above discourse thread.

And yes, we have definitely been moving away from static IDs because we got a little close to *running out of available system user IDs* a long time ago. Notice all the IDs that have been removed from `ids.nix`.
