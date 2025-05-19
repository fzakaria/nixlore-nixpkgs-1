From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: unconditional systemd-journald-audit.socket
Date: Mon, 19 May 2025 11:35:38 +0000
Message-ID: <408085.c2890680181@nixpkgs.nixlore.dev>
In-Reply-To: <408085@nixpkgs.nixlore.dev>
References: <408085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408085#issuecomment-2890680181
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.  I guess we can close the other PRs then; but I should open up an issue about the confusing behaviour of `security.audit.enable = false;`
