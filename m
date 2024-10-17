From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Thu, 17 Oct 2024 15:08:53 +0000
Message-ID: <336633.c2419817001@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419817001
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Report what is not the case. Did it work with an LTS kernel and the older tuxedo-keyboard package?

[It never worked on my InfinityBook](https://discourse.nixos.org/t/installing-tuxedo-keyboard-drivers/40161/4), but I assumed also maybe cause the package seemed very outdated. 

` lsmod` looks fine, `relpath` as well
