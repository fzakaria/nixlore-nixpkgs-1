From: "Gnuxie" <Gnuxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 11 Feb 2024 14:50:49 +0000
Message-ID: <274052.c1937775917@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-1937775917
X-GitHub-Login: Gnuxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt we're really not a fan of implementing anything involving environment variables upstream anytime soon. Please do not try to enforce personal niches onto upstream projects. The reason being that we have previously found it difficult to keep track of where values come from when they are passed ambiently via environment variables rather than explicitly via the cli, particularly when it comes to providing support for someone debugging an issue where they just give us logs etc.
