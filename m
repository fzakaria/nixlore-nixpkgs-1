From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: fix build; switch from qt5 to qt6
Date: Wed, 29 Nov 2023 00:31:20 +0000
Message-ID: <268874.r1754186734@nixpkgs.nixlore.dev>
In-Reply-To: <268874@nixpkgs.nixlore.dev>
References: <268874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268874#pullrequestreview-1754186734
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks fabulous, I'll merge when ofborg is green

Edit: Ofborg darwin builds timed out due to Qt 6.6.1 rebuild on master, but I've manually verified myself that this builds on aarch64-darwin and x86_64-darwin

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
