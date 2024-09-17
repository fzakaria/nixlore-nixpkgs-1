From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: 7.2.3 -> 7.2.4
Date: Tue, 17 Sep 2024 20:31:05 +0000
Message-ID: <342468.c2356865625@nixpkgs.nixlore.dev>
In-Reply-To: <342468@nixpkgs.nixlore.dev>
References: <342468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342468#issuecomment-2356865625
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 looks good but can't auto-merge because `deps.nix` isn't formatted. The update script generates a new `deps.nix` file but doesn't run nixfmt on it.
