From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Tue, 26 Aug 2025 21:00:49 +0000
Message-ID: <404946.c3225715359@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3225715359
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a post-`nix-channel` world I would strongly agree, since rolling back a lock file whenever your overrides break is trivial. `nix-channel --update`, however, cannot to my knowledge be undone leaving you stuck with a broken expression you may not have the time to fix then and there. Flakes are still experimental, and npins and co. are third party.

In principle I prefer failures to be loud, but there are _a lot_ of downstream users of nixpkgs...

EDIT: i'm being a silly goose, `--rollback` is very much a thing. I'm now in favor :+1:
