From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 20:52:04 +0000
Message-ID: <424594.c3066039281@nixpkgs.nixlore.dev>
In-Reply-To: <424594@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#issuecomment-3066039281
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which now throws an infinite recursion. Not sure if that can be prevented.

I can reproduce it and that's not good :/
Would be important that people can reuse settings values inside settings without having to use `rec`…
