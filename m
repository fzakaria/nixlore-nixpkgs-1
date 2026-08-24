From: "alextzulu" <alextzulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Mon, 24 Aug 2026 18:28:10 +0000
Message-ID: <398587.c5399580440@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-5399580440
X-GitHub-Login: alextzulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~How exactly do I use `networking.firewall.firewalld` to create the nixos zone?~~

~~I tried `networking.firewall.firewalld = true;` and it doesn't work.~~

Nevermind, the nixos zone is added just by enabaling firewalld.
