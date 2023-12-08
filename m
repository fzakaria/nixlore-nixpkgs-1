From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/syncthing: respect the dataDir option"
Date: Fri, 08 Dec 2023 09:49:34 +0000
Message-ID: <272850.c1846875678@nixpkgs.nixlore.dev>
In-Reply-To: <272850@nixpkgs.nixlore.dev>
References: <272850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272850#issuecomment-1846875678
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be done like that, but I think it should be a priority to fix the breaking change on the release channel - a revert is a simpler way of doing that.

Also, it's almost 5AM where I am and I'm worried of breaking something on-top of what's already broken, and should get some sleep 😅
