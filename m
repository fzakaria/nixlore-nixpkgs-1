From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchYarnBerryDeps
Date: Mon, 28 Apr 2025 11:36:23 +0000
Message-ID: <401777.c2834959445@nixpkgs.nixlore.dev>
In-Reply-To: <401777@nixpkgs.nixlore.dev>
References: <401777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401777#issuecomment-2834959445
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin: What do you mean? The Mastodon frontend isn't using yarn v1, but yarn berry (v4), which is a complete rewrite with a different lockfile format.
