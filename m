From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.11 -> 4.2.12
Date: Mon, 19 Aug 2024 09:47:55 +0000
Message-ID: <335771.c2296143351@nixpkgs.nixlore.dev>
In-Reply-To: <335771@nixpkgs.nixlore.dev>
References: <335771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335771#issuecomment-2296143351
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, bundix tries to remove the sources for `rexml`, which results in an eval error. I think it's safe to just not apply that change.
