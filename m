From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.12.0 -> 1.13.1
Date: Sat, 16 Dec 2023 01:40:41 +0000
Message-ID: <270136.c1858670276@nixpkgs.nixlore.dev>
In-Reply-To: <270136@nixpkgs.nixlore.dev>
References: <270136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270136#issuecomment-1858670276
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should backport this since it is a email client update for a client capable of rendering html malis and thus it has similar attack surfaces to a web browsers, also it is somewhat less likely to be attacked.
