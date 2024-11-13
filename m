From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 13 Nov 2024 07:03:29 +0000
Message-ID: <287923.c2472644812@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2472644812
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In regards to the `serverConfig` changes, on a `nixos-rebuild switch`, shouldn't it stop the qbittorrent service, apply the new settings, then start it? I don't observe this functionality locally.

that would be an approach if I was more sure of it.
my personal ideal would be the `serverConfig` acting as a base and then reapplying differences in the existing file as to keep both managed and unmanaged config, iirc nextcloud module here does something similar to this?
since that would afaict remove the need for the ability to disable managed config outright.

I haven't looked into doing either just yet as I wasn't sure they'd be whole solutions. well that and I've been very low availability to do much of anything 😅
