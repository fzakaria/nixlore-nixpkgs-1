From: "Lab-8916100448256" <Lab-8916100448256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: 5.0.9 -> 7.0.1
Date: Sat, 03 May 2025 07:39:46 +0000
Message-ID: <384343.c2848488238@nixpkgs.nixlore.dev>
In-Reply-To: <384343@nixpkgs.nixlore.dev>
References: <384343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384343#issuecomment-2848488238
X-GitHub-Login: Lab-8916100448256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. I noticed that the [6.0.0 release notes](https://doc.owncloud.com/ocis_release_notes.html#migration) mention that a clean slate is required for migration. Given this, we might want to consider creating a separate package, ocis_7, as this seems like a backward-incompatible upgrade.

This seems to apply only to the 6.x rolling releases. There is a document describing how to upgrade from 5.x to 7.0.0 production release : https://doc.owncloud.com/ocis/next/migration/upgrading_5.0.x_7.0.0.html
