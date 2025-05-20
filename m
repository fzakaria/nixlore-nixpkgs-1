From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: added .desktop file
Date: Tue, 20 May 2025 10:54:48 +0000
Message-ID: <403012.c2893904604@nixpkgs.nixlore.dev>
In-Reply-To: <403012@nixpkgs.nixlore.dev>
References: <403012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403012#issuecomment-2893904604
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it makes sense to install an icon. I can see multiple candidates in src.

I've added the cola/icons/git-cola.svg icon for all feasible icon sizes and rewrote desktopItems to use the files supplied by src, they seem to work alright.
