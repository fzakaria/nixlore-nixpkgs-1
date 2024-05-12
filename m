From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-stage-1/plymouth: Password prompt takes a long time to appear
Date: Sun, 12 May 2024 07:15:19 +0000
Message-ID: <266804.c2106147220@nixpkgs.nixlore.dev>
In-Reply-To: <266804@nixpkgs.nixlore.dev>
References: <266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266804#issuecomment-2106147220
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've noticed that the delay doesn't occur with plymouth enabled when using systemd boot from lanzaboote. With no lanzaboote (and no secure boot) I was getting this on every boot.

Is it possible that there's something wrong with our systemd-boot?
