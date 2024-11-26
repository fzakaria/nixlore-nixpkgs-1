From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove ca-derivations removeReferencesTo
Date: Tue, 26 Nov 2024 16:22:18 +0000
Message-ID: <359318.c2501307729@nixpkgs.nixlore.dev>
In-Reply-To: <359318@nixpkgs.nixlore.dev>
References: <359318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359318#issuecomment-2501307729
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks!
> 
> (But you need to remove the `ruby` one and send it to `staging` instead.)

Sorry I didn't add that this PR does not undo the `ruby` one. The commit https://github.com/NixOS/nixpkgs/pull/258705/commits/f391429b917a2f9ffb4136808c73fe3e11e46acd doesn't really _add_ a `removeReferencesTo` but replaces a ` ${removeReferencesTo}/bin/remove-references-to` with ` remove-references-to` so I would leave it alone
