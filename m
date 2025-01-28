From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Tue, 28 Jan 2025 17:02:01 +0000
Message-ID: <279434.c2619575302@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-2619575302
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly not yet. I however also haven't gotten around to taking a deeper look at this issue yet. The workaround of `systemctl --user restart xdg-desktop-portal.service` sadly works well enough for me not to have been bothered enough yet. It seemed to work better again for a while (i.e. less likely to be broken) with it recently having gotten worse again, but that might just be my perception, based on how many links I was attempting to open outside of my browser.
