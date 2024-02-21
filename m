From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eventlet: 0.33.3 -> 0.35.2
Date: Wed, 21 Feb 2024 00:31:05 +0000
Message-ID: <290272.r1891826022@nixpkgs.nixlore.dev>
In-Reply-To: <290272@nixpkgs.nixlore.dev>
References: <290272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290272#pullrequestreview-1891826022
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to staging-next for testing, built `python3Packages.{gunicorn,watchdog,celery}` on macos 12 x86_64 & nixos x86_64.

(these would make good `passthru.tests` additions along with `pgadmin4` when it's not otherwise-broken)

Reviewed-by: risicle <risicle@users.noreply.github.com>
