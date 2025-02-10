From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 10 Feb 2025 11:32:11 +0000
Message-ID: <376129.c2647719617@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2647719617
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review is failing on my system due to reasons unrelated to this PR, so I'm currently unable to test locally.

As this is a leaf package, you don't really need `nixpkgs-review`. Simply ensure that you can build `python31[2-3]Packages.torcheval` on the systems you have access to :)
