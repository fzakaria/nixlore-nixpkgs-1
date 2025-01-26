From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Sun, 26 Jan 2025 16:33:50 +0000
Message-ID: <332780.c2614496169@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2614496169
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw https://github.com/nextcloud/appstore/issues/1274 got implemented, so apps can now use SPDX identifiers in their appinfo/info.xml.
Should we re-open this issue to take another look at how we can now automatically parse this info to make apps available without manually adding them to the list?
From previous comments it seems like we still need to have some kind of blocklist for apps that don't work OOTB like recognize, but that should be doable.
