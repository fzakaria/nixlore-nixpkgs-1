From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 18:35:57 +0000
Message-ID: <386368.c2695238582@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2695238582
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On NixOS Unstable the label is quite long, causing (the quite useful) generation number to be cut off by Limine.
> How should this be handled?

I think the solution 48cf came up with is good for now, I'm thinking about contributing a solution to this upstream in limine. Maybe we could have the selected entry's label scroll like an LED sign? Or maybe flexible width for the UI? Both? This should be discussed upstream and then maybe we can match the systemd-boot module's behaviour.

> Should there be a warning if neither of the install options are active?

I think an assert would make it clearer as this could result in an unbootable system.
