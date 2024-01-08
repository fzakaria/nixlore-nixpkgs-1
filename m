From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] shared-mime-info: 2.3 -> 2.4
Date: Mon, 08 Jan 2024 15:33:58 +0000
Message-ID: <278999.c1881240287@nixpkgs.nixlore.dev>
In-Reply-To: <278999@nixpkgs.nixlore.dev>
References: <278999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278999#issuecomment-1881240287
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the concern is mass rebuild, since glib depends on this.
