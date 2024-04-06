From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.3.2 -> 0.18.3.3
Date: Sat, 06 Apr 2024 16:24:24 +0000
Message-ID: <301678.c2041130745@nixpkgs.nixlore.dev>
In-Reply-To: <301678@nixpkgs.nixlore.dev>
References: <301678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301678#issuecomment-2041130745
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge these PRs without testing.
monero-gui depends on the source of monero-cli: updating just this package sources creates an inconsistency.
