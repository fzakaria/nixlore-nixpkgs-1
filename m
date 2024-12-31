From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide/nixos: remove `with lib;` part 12
Date: Tue, 31 Dec 2024 19:44:43 +0000
Message-ID: <369419.c2566680250@nixpkgs.nixlore.dev>
In-Reply-To: <369419@nixpkgs.nixlore.dev>
References: <369419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369419#issuecomment-2566680250
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I'm thinking again about this: can somebody explain to me why we're doing it like this in the first place?

Like, new usages of the same pattern will come up so I think the time people "invested" on that would be way better served if tooling was developed that does this reliably and can be used by contributors easily on their new changes (and by maintainers on their code).

Fixing behind everyone's back is something that we'll never be done with given that new usages will arise every now and then (and yes, I consider it a horrible contribution experience if we'd actually block PRs by asking people to... idk... remove `with`s or add spaces between `{}` or what not).
