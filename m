From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 11:45:45 +0000
Message-ID: <357830.r2454179061@nixpkgs.nixlore.dev>
In-Reply-To: <357830@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#pullrequestreview-2454179061
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I hope I don't seam to picky :)

One thing that currently completely missing from the module is handling the SMTP password, this will probably require some preStart config patching. Have a look at the `wg-access-server` module I've done something like that there.
