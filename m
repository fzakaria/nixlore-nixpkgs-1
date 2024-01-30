From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] systemd v255
Date: Tue, 30 Jan 2024 23:21:25 +0000
Message-ID: <268521.c1918079618@nixpkgs.nixlore.dev>
In-Reply-To: <268521@nixpkgs.nixlore.dev>
References: <268521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268521#issuecomment-1918079618
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well, a soft-reboot is significantly more severe than a stc. It actually stops everything, doesn't it?

[at least it tries to](https://www.freedesktop.org/software/systemd/man/latest/systemd-soft-reboot.service.html). and you can (and we will probably have to) do exceptions.
