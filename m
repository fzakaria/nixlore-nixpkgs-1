From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid: 1.4.2 -> 1.4.3; add update script, move to by-name, format, and other cleanup
Date: Thu, 12 Dec 2024 13:26:07 +0000
Message-ID: <346270.c2538916311@nixpkgs.nixlore.dev>
In-Reply-To: <346270@nixpkgs.nixlore.dev>
References: <346270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346270#issuecomment-2538916311
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.4.3 doesn't work for me. I have to revert [waydroid/waydroid#1315](https://github.com/waydroid/waydroid/pull/1315). Does it work for you?

I had the same issue when I tried to update this package to 1.4.3 . It might be the lxc version we're using, some misplaced paths in /run on NixOS or the Waydroid devs did not properly write the lxc config file. Either way lxc won't bind-mount the wayland and pulse sockets. I tried to edit the lxc config file by hand and from what I recall there was an issue with relative paths?
