From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: set color default to dark background
Date: Wed, 16 Oct 2024 09:44:57 +0000
Message-ID: <348776.c2416285251@nixpkgs.nixlore.dev>
In-Reply-To: <348776@nixpkgs.nixlore.dev>
References: <348776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348776#issuecomment-2416285251
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no highlighting by default, and the terminal displayed the information correctly. Right now on a black background the navy blue color is almost invisible.
This patch changes color from navy blue to blue, and it is clearly visible in the terminal.

https://github.com/iproute2/iproute2/blob/6887a0656dad7bb826deea6242f4d7462ee96014/configure#L490
