From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update: Mistakenly alters `tag` when called via bulk update script
Date: Sat, 08 Feb 2025 00:03:22 +0000
Message-ID: <379898.c2644350292@nixpkgs.nixlore.dev>
In-Reply-To: <379898@nixpkgs.nixlore.dev>
References: <379898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379898#issuecomment-2644350292
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am aware of the shortcomings of the update script. I can only improve it gradually, I'm mostly doing python maintenance alone.

We could skip packages with bespoke update scripts, I guess.
