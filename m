From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pixel-font-builder: 0.0.10 -> 0.0.14
Date: Sat, 06 Jan 2024 01:04:45 +0000
Message-ID: <277959.c1879472863@nixpkgs.nixlore.dev>
In-Reply-To: <277959@nixpkgs.nixlore.dev>
References: <277959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277959#issuecomment-1879472863
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit trigger happy with the approve button.

It seems like these dependencies are quite tightly coupled during version bumps. I think having the ryantm-bot creating version bumps for the packages individually might create more bad than it does good. I'll open a new PR bumping several dependencies at once, and remove the auto update scripts.
