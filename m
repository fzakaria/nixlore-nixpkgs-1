From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: wait for start notification to prevent startup race
Date: Wed, 13 Dec 2023 22:51:46 +0000
Message-ID: <273878.c1854819783@nixpkgs.nixlore.dev>
In-Reply-To: <273878@nixpkgs.nixlore.dev>
References: <273878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273878#issuecomment-1854819783
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created #274087. Once it's merged I'll do a manual backport PR with all these changes, including Nebula 1.8 which adds the more predictable systemd service start behavior.
