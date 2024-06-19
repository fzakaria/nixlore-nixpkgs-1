From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 16:10:42 +0000
Message-ID: <307068.c2179056957@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2179056957
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try setting `systemd.journald.forward_to_console` on the kernel command line and see if you can get the logs that way
