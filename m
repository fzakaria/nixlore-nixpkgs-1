From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-signal: 0.6.3 -> 0.7.0
Date: Tue, 03 Sep 2024 14:04:25 +0000
Message-ID: <337534.r2277550471@nixpkgs.nixlore.dev>
In-Reply-To: <337534@nixpkgs.nixlore.dev>
References: <337534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337534#pullrequestreview-2277550471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package change looks good.
The module change looks reasonable, but I haven't tested it since my setup is older than the NixOS modules and I never bothered to migrate.

About the migration for encryption: I might've found an issue in the upgrade instructions, but first need to talk the authors since I'm not sure about the security implications. Since that's an issue about 0.6.3 and not about 0.7.0 it's not a blocker for this PR though.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
