From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-01-29
Date: Mon, 29 Jan 2024 15:38:46 +0000
Message-ID: <284724.c1914957289@nixpkgs.nixlore.dev>
In-Reply-To: <284724@nixpkgs.nixlore.dev>
References: <284724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284724#issuecomment-1914957289
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No plans from my side. Also, won't be able to test it for now I'm afraid since I'm still on zfs 2.1 and it seems as if I can't go beyond 6.5 for now.

ZFS 2.1 can go beyond 6.5, but I didn't upstream the patches for that yet (working since 6.7-rc1 to be honest.), upstream has them for 2.2 series but no one bothered backporting them to 2.1 series. My production is running on 6.7 just fine.
