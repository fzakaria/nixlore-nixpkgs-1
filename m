From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Sat, 18 May 2024 00:05:34 +0000
Message-ID: <311789.c2118510594@nixpkgs.nixlore.dev>
In-Reply-To: <311789@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#issuecomment-2118510594
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the libuuid diff because I determined it was not actually needed for the stdenv. If I rediscover the thing that prompted it, I'll investigate whether util-linux can satisfy it.
