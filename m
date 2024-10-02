From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.furo: 2024.5.6 -> 2024.8.6
Date: Wed, 02 Oct 2024 20:08:17 +0000
Message-ID: <345878.c2389583813@nixpkgs.nixlore.dev>
In-Reply-To: <345878@nixpkgs.nixlore.dev>
References: <345878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345878#issuecomment-2389583813
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, this should target `staging`

`python-updates` is currently being worked on, and is being built https://shells.darmstadt.ccc.de/~hexa/460.html

`staging` is not build in hydra and it's not until next `staging-next` cycle that it will be looked at, i am pretty sure `python-updates` will be merged before that
