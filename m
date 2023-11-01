From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 14:50:42 +0000
Message-ID: <264717.r1708388668@nixpkgs.nixlore.dev>
In-Reply-To: <264717@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#pullrequestreview-1708388668
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A better approach than this would be packaging [picolove](https://github.com/picolove/picolove) and making this simply run the celeste-classic cartridge via picolove (this would keep unfree lua code but remove unfree native code built by random people on speedrun.com). But it's completely up to you, and I'm approving this since it works fine.

Reviewed-by: chayleaf <chayleaf@users.noreply.github.com>
