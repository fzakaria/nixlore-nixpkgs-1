From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Sat, 06 Jan 2024 18:08:51 +0000
Message-ID: <266804.c1879771602@nixpkgs.nixlore.dev>
In-Reply-To: <266804@nixpkgs.nixlore.dev>
References: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804#issuecomment-1879771602
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that the delay doesn't occur with plymouth enabled when using systemd boot from lanzaboote. With no lanzaboote (and no secure boot) I was getting this on every boot.
