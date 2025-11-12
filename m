From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Wed, 12 Nov 2025 14:09:51 +0000
Message-ID: <394136.c3522135909@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3522135909
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I didn't consider yet, but that will probably be useful in the future: We should also be able to handle and set nested keys, as they can be used for secrets too. Just because we don't have an example right now, doesn't mean it can't happen.
We can postpone it though, as @kraftnix' use-case will work with this and mine in https://github.com/NixOS/nixpkgs/pull/460529 will also work just fine.
