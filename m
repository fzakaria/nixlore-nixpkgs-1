From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.45.3 -> 0.46.4
Date: Sat, 19 Apr 2025 15:52:56 +0000
Message-ID: <399709.c2816761442@nixpkgs.nixlore.dev>
In-Reply-To: <399709@nixpkgs.nixlore.dev>
References: <399709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399709#issuecomment-2816761442
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my self-hosted instance imploded from the update

Oof, sorry to hear that. It is true that the local user data migration for the Anytype client here is done automatically and should not cause issues to the users, but migrating the Anytype server database is another issue entirely. Might be a good idea to create a bug report in the Anytype forum, as this is the first issue with migrating the self-hosted server-side database I read about since the update.
