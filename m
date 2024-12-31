From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-option: rewrite as a nix script, 2nd try
Date: Tue, 31 Dec 2024 22:10:22 +0000
Message-ID: <369151.c2566731607@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2566731607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay that actually sounds very much like the filesets thing then. But it doesn’t use filesets and doesn’t look like it depends on anything that does so I’m a bit confused.

I’m a little worried it’s `env.nixosOptionNix` causing the issue but I hope not.
