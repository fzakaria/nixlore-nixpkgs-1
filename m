From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.19.3 -> 2.22.1, add misilelab to maintainers
Date: Sun, 29 Dec 2024 17:01:18 +0000
Message-ID: <368557.c2564782542@nixpkgs.nixlore.dev>
In-Reply-To: <368557@nixpkgs.nixlore.dev>
References: <368557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368557#issuecomment-2564782542
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should patch it because we won't be able to update automatically.
Instead, it is better to override resolvelib in pdm. Feel free to take my code from https://github.com/NixOS/nixpkgs/pull/353056 .
