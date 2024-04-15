From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: use sri hash in updateScript
Date: Mon, 15 Apr 2024 15:33:05 +0000
Message-ID: <304314.c2057147752@nixpkgs.nixlore.dev>
In-Reply-To: <304314@nixpkgs.nixlore.dev>
References: <304314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304314#issuecomment-2057147752
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why haven't you removed the previous hash variable?

> NEW_HASH=$(nix-prefetch-url --type sha256 $URL)
