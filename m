From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cron-descriptor: 1.2.35 -> 1.4
Date: Tue, 23 Jan 2024 11:49:32 +0000
Message-ID: <280845.r1838568951@nixpkgs.nixlore.dev>
In-Reply-To: <280845@nixpkgs.nixlore.dev>
References: <280845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280845#pullrequestreview-1838568951
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

One package which depends on cron-descriptor, apache-airflow, failed to build. This however seems unrelated to this cron-descriptor upgrade:
`> ModuleNotFoundError: No module named 'connexion.decorators.validation'
`

Reviewed-by: phaer <phaer@users.noreply.github.com>
