From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.guard-collection: init at 2023-11-13, vimPlugins.guard-nvim: init at 2023.11.27
Date: Fri, 22 Dec 2023 14:28:44 +0000
Message-ID: <270510.c1867750330@nixpkgs.nixlore.dev>
In-Reply-To: <270510@nixpkgs.nixlore.dev>
References: <270510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270510#issuecomment-1867750330
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teto how important is it for a `vimPlugins` PR to do the update script thing vs. just adding the new plugins like this PR does?

I actually prefer how this PR does. I would prefer that adding a new plugin doesn't automatically update all of them. This would need changes in the script and a broader consensus too.

This passes nixpkgs-review let's merge
