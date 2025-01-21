From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: put the profile scripts into `etc/profile.d`
Date: Tue, 21 Jan 2025 20:32:22 +0000
Message-ID: <373288.c2605680380@nixpkgs.nixlore.dev>
In-Reply-To: <373288@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288#issuecomment-2605680380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do they shard by commit hash and some of the shards are broken? (Trying to make sense that rolling back kind of helped)

Interesting idea. In that case amending the commit without changes to get a different hash should help.
