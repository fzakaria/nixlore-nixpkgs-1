From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: 27.0 -> 27.0.1
Date: Tue, 23 Jul 2024 15:59:04 +0000
Message-ID: <329427.c2245636307@nixpkgs.nixlore.dev>
In-Reply-To: <329427@nixpkgs.nixlore.dev>
References: <329427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329427#issuecomment-2245636307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/by-name` check failure was [a problem on master](https://github.com/NixOS/nixpkgs/pull/329436), a rebase should fix it :)

And the reason it works locally is because the failure depends on the Nix version. This will be improved in the future
