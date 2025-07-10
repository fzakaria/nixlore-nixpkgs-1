From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd-oomd: add After=systemd-sysusers.service
Date: Thu, 10 Jul 2025 12:54:03 +0000
Message-ID: <424035.c3057335428@nixpkgs.nixlore.dev>
In-Reply-To: <424035@nixpkgs.nixlore.dev>
References: <424035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424035#issuecomment-3057335428
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream includes `After = systemd-sysusers.service`: https://github.com/systemd/systemd/blob/dc6e9c548bf748fa8cbb479a27dcf64ba7689bc0/units/systemd-oomd.service.in#L23 but I don't see that statement in `systemctl cat systemd-oomd` on `-unstable`.
