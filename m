From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Tue, 22 Oct 2024 17:43:03 +0000
Message-ID: <350379.c2429884654@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#issuecomment-2429884654
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the backport specifically we should have factorio_2 as a new package, and bump factorio to the latest 1.x release. This will be a bit weird when people upgrade to unstable or the next release but such is life.
