From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: add writeGo[Bin]
Date: Sat, 28 Jun 2025 08:47:50 +0000
Message-ID: <420707.c3015120636@nixpkgs.nixlore.dev>
In-Reply-To: <420707@nixpkgs.nixlore.dev>
References: <420707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420707#issuecomment-3015120636
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I avoid using strip and just use native `-ldflags="-s"` instead? It seems we can’t use strip on Darwin unless sandbox is set to relaxed or false.
