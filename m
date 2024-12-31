From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Tue, 31 Dec 2024 18:07:26 +0000
Message-ID: <368048.c2566633494@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#issuecomment-2566633494
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it's an application and no other PR depends on it i'd prefer to wait for a release.

You can write it in a way that now it points to latest version with this patch merged but setup the update script to update on releases instead of commits (nix-update-script or gitUpdater) so it can be properly bot-updated on the next release and see if someone takes a look and merges or play it safe and wait for the release then bump the PR.

It depends on your sisyphus tolerance.
