From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: 0.17.0 -> 0.18.0; nixos/homebox: update defaults
Date: Mon, 17 Mar 2025 15:51:11 +0000
Message-ID: <388655.c2730028367@nixpkgs.nixlore.dev>
In-Reply-To: <388655@nixpkgs.nixlore.dev>
References: <388655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388655#issuecomment-2730028367
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good Point. I think if I understand https://github.com/sysadminsmedia/homebox/blob/3725c6d161eaadd19e6704cd1986f6e3e7c12d44/backend/app/api/main.go#L189-L213  correctly the migrations get applied automatically from the api. So I should probably rather remove the `migrate` binary.
