From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add nginx.virtualHost option
Date: Thu, 01 Aug 2024 22:42:32 +0000
Message-ID: <331618.r2214159963@nixpkgs.nixlore.dev>
In-Reply-To: <331618@nixpkgs.nixlore.dev>
References: <331618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331618#pullrequestreview-2214159963
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I consider this to be an anti-pattern and I'd really like to see it gone everywhere in nixpkgs: https://github.com/NixOS/nixpkgs/issues/313412

The module system is there to be used. If you need a special vhost, use the nginx module (or override parts of it to be precise).
