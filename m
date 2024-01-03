From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix dbport in config.php
Date: Wed, 03 Jan 2024 15:32:14 +0000
Message-ID: <278493.r1802436875@nixpkgs.nixlore.dev>
In-Reply-To: <278493@nixpkgs.nixlore.dev>
References: <278493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278493#pullrequestreview-1802436875
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd prefer to drop dbport altogether and just tell people to use `dbhost` all the time. That way we're completely consistent there with upstream.
