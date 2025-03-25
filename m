From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nextcloud: add maintainer team, update docs about maintainership of apps
Date: Tue, 25 Mar 2025 14:35:39 +0000
Message-ID: <393069.c2751479245@nixpkgs.nixlore.dev>
In-Reply-To: <393069@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069#issuecomment-2751479245
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a closer look and the source has also not seen any activity in the last 4 years: https://github.com/nextcloud/news-updater. I assume, that not that many people are using it at all.
Given that it's also only the package without any NixOS module for it, I think it would be fine to remove it and decrease the maintenance burden.
