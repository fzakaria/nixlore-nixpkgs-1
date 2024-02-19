From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2024-01-29 -> 0.20.1-unstable-2024-02-18, cleanup
Date: Mon, 19 Feb 2024 12:26:26 +0000
Message-ID: <289943.c1952345437@nixpkgs.nixlore.dev>
In-Reply-To: <289943@nixpkgs.nixlore.dev>
References: <289943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289943#issuecomment-1952345437
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! I didn't change `shards.nix` to sri format though because that file is generated automatically by `crystal2nix`. We probably need to update that to generate hashes in sri format.
