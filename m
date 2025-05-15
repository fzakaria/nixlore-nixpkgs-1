From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Thu, 15 May 2025 21:51:58 +0000
Message-ID: <398620.c2885135483@nixpkgs.nixlore.dev>
In-Reply-To: <398620@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#issuecomment-2885135483
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant to update, but the `propagatedBuildInput` is now an `optional` via `.override`, which adds `buildstream-plugins`.

Generally Buildstream would auto-discover `buildstream-plugins` via `pip`, but this isn't possible easily in Nix, so this solution is a way for now.
