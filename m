From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbctl: 0.14 -> 0.16
Date: Thu, 12 Dec 2024 00:55:30 +0000
Message-ID: <332560.c2537511312@nixpkgs.nixlore.dev>
In-Reply-To: <332560@nixpkgs.nixlore.dev>
References: <332560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332560#issuecomment-2537511312
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would probably be good to add release notes since migrating sbctl to the new configuration layout makes it break lanzaboote configs, as per nix-community/lanzaboote#413. It's not hard to fix, but does require manual intervention.
