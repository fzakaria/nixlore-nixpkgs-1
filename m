From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 07 Jul 2025 08:36:29 +0000
Message-ID: <422331.c3043990374@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3043990374
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The X server or wayland compositor should set the keyboard in raw mode and interpret the scan codes sent by the keyboard. Here it looks like some key events are slipping through. See https://unix.stackexchange.com/a/16555.
