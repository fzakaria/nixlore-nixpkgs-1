From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.5.1 -> 2.7.1
Date: Thu, 26 Oct 2023 16:20:40 +0000
Message-ID: <263247.c1781443007@nixpkgs.nixlore.dev>
In-Reply-To: <263247@nixpkgs.nixlore.dev>
References: <263247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263247#issuecomment-1781443007
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that whatever caused fishnet to be marked as only supporting x86_64 doesn't seem to be an issue anymore, everything is working fine on on aarch64-linux.

So the platforms limitation can probably be removed.
