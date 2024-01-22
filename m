From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.timeout does not work with systemd-boot
Date: Mon, 22 Jan 2024 14:44:53 +0000
Message-ID: <266147.c1904153779@nixpkgs.nixlore.dev>
In-Reply-To: <266147@nixpkgs.nixlore.dev>
References: <266147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266147#issuecomment-1904153779
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that was the solution. It seems that I at some point accidentally pressed `t` on the boot screen, which changed the timeout from "determined by config" to "no timeout". This can be undone with the commands you wrote, or by pressing `shift+t`.
