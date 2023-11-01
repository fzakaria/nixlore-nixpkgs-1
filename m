From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable sysusers by default
Date: Wed, 01 Nov 2023 20:18:25 +0000
Message-ID: <264879.c1789616285@nixpkgs.nixlore.dev>
In-Reply-To: <264879@nixpkgs.nixlore.dev>
References: <264879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264879#issuecomment-1789616285
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just read through the [notes](https://pad.lassul.us/nixos-perlless-activation) you provided... sounds really cool :+1:

`systemd-sysusers` isn't nearly as feature filled as our `perl` scripts... but most of that gap magically goes away with `/etc` as an overlayfs - awesome stuff!
