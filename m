From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Tue, 20 Feb 2024 10:38:33 +0000
Message-ID: <287506.c1953928510@nixpkgs.nixlore.dev>
In-Reply-To: <287506@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#issuecomment-1953928510
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you maybe using impermanence and/or mutable users?

immutable users: no. impermanence: yes. unfortunately a different one from the nix-community `impermanence` module most are using, so i can't share an easily reproducible config. it's good to know the users activation script is resilient against misconfigured `hashedPasswordFile` outside of impermanence though.

maybe i'll toy with providing an `options.warnings.apply` function that filters out specific warnings. i think option type merging works in a way that allows me to do that externally, or at least, it'd be good for me to learn if that's possible :)
