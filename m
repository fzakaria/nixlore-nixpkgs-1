From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.step-ca: wait for caddy to finish ACME dance
Date: Sat, 15 Feb 2025 22:22:41 +0000
Message-ID: <382212.r2619503238@nixpkgs.nixlore.dev>
In-Reply-To: <382212@nixpkgs.nixlore.dev>
References: <382212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382212#pullrequestreview-2619503238
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I had to run the VM tests three times before hitting the race, but it does happen and this fixes it.

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
