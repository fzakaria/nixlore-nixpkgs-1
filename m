From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: add allowLocalConnections option
Date: Fri, 19 Dec 2025 17:08:42 +0000
Message-ID: <347209.c3675859854@nixpkgs.nixlore.dev>
In-Reply-To: <347209@nixpkgs.nixlore.dev>
References: <347209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347209#issuecomment-3675859854
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is fine to expose (though it'd be much neater to have a more general solution to #317225).

This particular PR now needs a rebase, reformat, and while the PR title was updated the commit title is still the old one.

I'm not a huge fan of the fact that the NixOS module option name doesn't directly map to the json option name, but I don't have a great suggestion either.
