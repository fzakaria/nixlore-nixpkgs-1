From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Thu, 19 Jun 2025 09:40:05 +0000
Message-ID: <363209.c2987435387@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-2987435387
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That now fixed: users configured manually outside NixOS configuration won't have their lingering settings changed by the NixOS linger-users.service unit.

I've also spotted and fixed a minor bug where a user's `systemd.package` configuration isn't respected by linger-users.service.
