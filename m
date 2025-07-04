From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: add interact support
Date: Fri, 04 Jul 2025 02:18:41 +0000
Message-ID: <421942.c3034210074@nixpkgs.nixlore.dev>
In-Reply-To: <421942@nixpkgs.nixlore.dev>
References: <421942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421942#issuecomment-3034210074
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) again, I realized I forgot to add pre,post hooks to the phases.
It should be fixed now.
