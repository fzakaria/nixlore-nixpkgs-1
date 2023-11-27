From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 27 Nov 2023 23:24:11 +0000
Message-ID: <270429.c1828795006@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#issuecomment-1828795006
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using [6ea3a51](https://github.com/NixOS/nixpkgs/pull/270429/commits/6ea3a511ef86e08c99f2fff69d8915b491ce1a5c) I can build `jellyfin-ffmpeg`, Jellyfin transcodes.
> 
> I can not speak to any potential impact of changing `nv-codec-headers-11` to `nv-codec-headers-12` in general.

This is needed, otherwise it won't build.
