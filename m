From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber: missing shared library libxml2
Date: Wed, 02 Jul 2025 09:44:36 +0000
Message-ID: <421440.c3027189389@nixpkgs.nixlore.dev>
In-Reply-To: <421440@nixpkgs.nixlore.dev>
References: <421440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421440#issuecomment-3027189389
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Also why adding a library to `home.packages`? It's not gonna be used from there + you already wrapped the program with it)
