From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: init at 1.0.18
Date: Sun, 27 Oct 2024 20:14:51 +0000
Message-ID: <351459.c2440160588@nixpkgs.nixlore.dev>
In-Reply-To: <351459@nixpkgs.nixlore.dev>
References: <351459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351459#issuecomment-2440160588
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexandru0-dev Thanks for checking again! I was finally able to reproduce the issue. I believe I couldn't replicate it initially because the necessary Cargo dependencies were already present in my Nix store from previous packaging attempts. As a result, Nix bypassed reading `Cargo.lock` and used the cached dependencies instead. Once I deleted the relevant files from my Nix store, the error appeared as expected.
