From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Sat, 28 Jun 2025 11:10:33 +0000
Message-ID: <378214.c3015188113@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-3015188113
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should update that to be more precise, too?

Locating where the notice exists in the nixpkgs-update code proves easy, but I to struggle figure out how to make it conditional. I'm not comfortable enough with haskell to figure out how to list the filenames modified. Anyway instead of recreating the logic in nixpkgs-update we could preferably instead just invoke the merge-bot and have it test the patch.
