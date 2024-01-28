From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD graphical glitch on newer kernels (6.7+)
Date: Sun, 28 Jan 2024 10:28:04 +0000
Message-ID: <284111.c1913547502@nixpkgs.nixlore.dev>
In-Reply-To: <284111@nixpkgs.nixlore.dev>
References: <284111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284111#issuecomment-1913547502
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this glitch on 6.7.2 kernel.


### Additional information
Disabling one of both displays, seem to fix the glitch (until the display is re-enabled) so it does seem to be closely related to having multiple displays.
