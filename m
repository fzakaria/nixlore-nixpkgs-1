From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.3.0 -> 1.3.1
Date: Sun, 20 Oct 2024 02:03:07 +0000
Message-ID: <349891.c2424404718@nixpkgs.nixlore.dev>
In-Reply-To: <349891@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891#issuecomment-2424404718
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update seems to have downgraded a bunch of versions in the cargo lock and reintroduced the duplicate dependency in the cargo.lock. Might be nice to have a proper update script in this derivation.
