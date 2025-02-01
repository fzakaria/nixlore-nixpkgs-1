From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] incus: 6.8.0 -> 6.9.0
Date: Sat, 01 Feb 2025 09:15:56 +0000
Message-ID: <376767.c2628870112@nixpkgs.nixlore.dev>
In-Reply-To: <376767@nixpkgs.nixlore.dev>
References: <376767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376767#issuecomment-2628870112
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't think of a general solution that wouldn't involve throwing errors on upgrade to force the users to specifically consent to the schema update, and that doesn't feel like it's "the nixos way" :(

The only thing that did occur to me is a way to request a minimum incus version, e.g. if you need a specific feature like I did. That could always select LTS where possible, and only non-LTS where necessary, eventually switching the user back to a later LTS when it had 'caught up.' But if I'm the only person doing weird things that may still be overkill :)
