From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Mon, 07 Apr 2025 01:08:29 +0000
Message-ID: <376838.c2781793735@nixpkgs.nixlore.dev>
In-Reply-To: <376838@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#issuecomment-2781793735
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just disabled the MySQL tests on aarch64. It's already slow enough on x86_64, and Postgres is the default anyway.
