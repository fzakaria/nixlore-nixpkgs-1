From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-headers,vulkan-loader: 1.3.283.0 -> 1.3.289
Date: Sat, 06 Jul 2024 15:56:15 +0000
Message-ID: <325038.c2211804311@nixpkgs.nixlore.dev>
In-Reply-To: <325038@nixpkgs.nixlore.dev>
References: <325038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325038#issuecomment-2211804311
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Won't the automatic migration take care of that? I thought we weren't supposed to migrate manually.

The manual migration is allowed in a PR in which another modification takes place.
Updates and refactors are the best opportunity for this.
(This can be useful, since the recent merge bot can merge updates from Ryanbot inside by-name hierarchy.)

Besides it, the mere migration of files is not recommended.
