From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/komga: introduce 'settings' option
Date: Fri, 29 Nov 2024 09:37:44 +0000
Message-ID: <345594.c2507427671@nixpkgs.nixlore.dev>
In-Reply-To: <345594@nixpkgs.nixlore.dev>
References: <345594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345594#issuecomment-2507427671
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mind linking the rfc? had trouble finding it on my mobile lol

[Here it is](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).

> wouldn't it be better to use an assert to explain the change?

That'd be breaking the user's config gratuitously when we can just tell them "hey, it's deprecated" but keep their configuration building.
