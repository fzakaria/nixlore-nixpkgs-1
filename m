From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] incus: 6.8.0 -> 6.9.0
Date: Fri, 31 Jan 2025 21:29:12 +0000
Message-ID: <376767.c2628431149@nixpkgs.nixlore.dev>
In-Reply-To: <376767@nixpkgs.nixlore.dev>
References: <376767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376767#issuecomment-2628431149
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the db schema changed for 6.5, so using incus-lts (6.0.x) wouldn't be an easy option for anyone hit by this. I suppose we could add an explicit 6.8 package? But maybe not worth it unless anyone else complains :)
