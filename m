From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.13.0 -> 0.13.2
Date: Tue, 06 Feb 2024 13:33:22 +0000
Message-ID: <286744.c1929625352@nixpkgs.nixlore.dev>
In-Reply-To: <286744@nixpkgs.nixlore.dev>
References: <286744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286744#issuecomment-1929625352
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the port to stable thing, as this would mean stable would receive a "minor" upgrade (0.12->0.13), but it shouldn't be breaking from what I can see (only database migration which runs automatically and new configuration options which all have sensible default values)
