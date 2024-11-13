From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: fix x86 darwin
Date: Wed, 13 Nov 2024 14:25:31 +0000
Message-ID: <355675.c2473772726@nixpkgs.nixlore.dev>
In-Reply-To: <355675@nixpkgs.nixlore.dev>
References: <355675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355675#issuecomment-2473772726
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you trying to fix `ddclient` or `ddnet`? `ddclient` (the file you have modified here) is not supported on darwin it seems (`platforms = platforms.linux`)
