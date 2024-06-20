From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 20 Jun 2024 12:43:05 +0000
Message-ID: <314440.c2180576855@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2180576855
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Radicle v1.0.0-rc.11 [has been released](https://radicle.zulipchat.com/#narrow/stream/409174-announcements/topic/1.2E0.2E0-rc.2E11).
This includes some breaking changes, notable:
>radicle-httpd and rad-web are no longer part of this release, they are
>now part of the radicle-explorer repo and will be released separately.

Do you want to include the newer release here in the PR and update the raddicle-httpd service, or should we merge this one and update radicle alongside this module in a seperate PR?
