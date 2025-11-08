From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sat, 08 Nov 2025 17:46:22 +0000
Message-ID: <363209.c3506750073@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-3506750073
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and you probably need to target this PR against the new-ish `staging-nixos` branch to bundle it together with kernel update. Makes hydra load more manageable.
