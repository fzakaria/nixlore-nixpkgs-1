From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove unnecessary store references
Date: Mon, 24 Jun 2024 06:31:04 +0000
Message-ID: <322025.c2185715507@nixpkgs.nixlore.dev>
In-Reply-To: <322025@nixpkgs.nixlore.dev>
References: <322025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322025#issuecomment-2185715507
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look at #294504, which is almost ready (just some more reviewing + merge). The idea is to allow those references in the `-dev` output, but disallow them in the default and `-lib` outputs. Does that already do what you want to achieve?
