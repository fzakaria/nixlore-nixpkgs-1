From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sssd: use upstream unit directives
Date: Tue, 15 Jul 2025 21:00:55 +0000
Message-ID: <420205.c3075644153@nixpkgs.nixlore.dev>
In-Reply-To: <420205@nixpkgs.nixlore.dev>
References: <420205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420205#issuecomment-3075644153
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `on-abnormal` instead of `always`?

EDIT: Well, that's what https://github.com/SSSD/sssd/blob/master/src/sysv/systemd/sssd.service.in uses.
