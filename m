From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.5.0 -> 1.6.0
Date: Mon, 22 Jan 2024 12:45:44 +0000
Message-ID: <281316.c1903931243@nixpkgs.nixlore.dev>
In-Reply-To: <281316@nixpkgs.nixlore.dev>
References: <281316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281316#issuecomment-1903931243
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in the future we should do upgrades guarded by `system.stateVersion`, the upgrade of the local database seemed to be non trivial.
