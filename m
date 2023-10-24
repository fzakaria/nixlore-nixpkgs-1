From: "andreyadrian" <andreyadrian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: partially revert #181674
Date: Tue, 24 Oct 2023 04:34:08 +0000
Message-ID: <262135.c1776524952@nixpkgs.nixlore.dev>
In-Reply-To: <262135@nixpkgs.nixlore.dev>
References: <262135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262135#issuecomment-1776524952
X-GitHub-Login: andreyadrian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nrdxp Do you see any reason if this would break your original PR?
> 
> Not that I see, I'll rebase my system with this patch and see how it goes soonish.

Did it work fine?

> @nrdxp You would only be affected by this if you tested nvidia 545 beta release (it was merged couple days ago) and didn't use X11 Server (as root). This is basically a workaround around the bug in the upstream beta.

Indeed, that was exactly my case. I had to reverted back to stable, because the current drivers 545 as it is is not working with Wayland
