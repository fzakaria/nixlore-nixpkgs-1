From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devede: 4.17.0 -> 4.19.0
Date: Thu, 16 Jan 2025 03:00:04 +0000
Message-ID: <368879.c2594371137@nixpkgs.nixlore.dev>
In-Reply-To: <368879@nixpkgs.nixlore.dev>
References: <368879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368879#issuecomment-2594371137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mplayer fails to build

```
> mplayer.c: In function 'main':
> mplayer.c:3541:41: error: passing argument 2 of 'stream_write_buffer' from incompatible pointer type [-Wincompatible-pointer-types]
>  3541 |                 stream_write_buffer(os, &in_size, 4);
>       |                                         ^~~~~~~~
>       |                                         |
>       |                                         int *
