From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: givaro (dependency of sage)
Date: Wed, 01 Jan 2025 09:53:35 +0000
Message-ID: <369884.c2566935115@nixpkgs.nixlore.dev>
In-Reply-To: <369884@nixpkgs.nixlore.dev>
References: <369884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369884#issuecomment-2566935115
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for sage will need this one too https://github.com/NixOS/nixpkgs/pull/369907 for mpfi and I have a couple of others I haven't opened PRs for yet. sage has lots of dependancies -- should not expect a quick fix.
