From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 30 Jul 2025 14:17:27 +0000
Message-ID: <419487.c3136563141@nixpkgs.nixlore.dev>
In-Reply-To: <419487@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#issuecomment-3136563141
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it should be required, given that running as non-root will most likely mean that timekpr will only be able to manage processes running under that specific user.
