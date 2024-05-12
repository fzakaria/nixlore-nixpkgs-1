From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Sun, 12 May 2024 00:41:49 +0000
Message-ID: <303745.c2106073192@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2106073192
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, if you want to understand the options, you could read the relevant parts of the [systemd.exec(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html)  and [systemd.resource-contro(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd.resource-control.html) man pages. 
`systemd-analyze security ydotoold.service` also gives a short explanation for every option that is taken into consideration for the security score.
