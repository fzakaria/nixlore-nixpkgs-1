From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.2.1 -> 1.3.0
Date: Mon, 03 Jun 2024 21:45:02 +0000
Message-ID: <316792.c2146179191@nixpkgs.nixlore.dev>
In-Reply-To: <316792@nixpkgs.nixlore.dev>
References: <316792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316792#issuecomment-2146179191
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be interesting to preemptively patch in https://dev.gnupg.org/rP23753cfb03c61e9c6534c1410e470ab85babc05a
so that `kwallet` integration would work on KDE. Quoted from https://wiki.archlinux.org/title/GnuPG#pinentry:

> Note: When using [KDE](https://wiki.archlinux.org/title/KDE), the Secret Service API integration is disabled due to [a change in pinentry](https://dev.gnupg.org/rPefb6de7fb2c15c1e31349b80fa7c8c1d4694c6cf). A workaround is to ensure that gpg-agent is started with the XDG_SESSION_DESKTOP environment variable set to a value that doesn't contain "kde". When [this change to pinentry](https://dev.gnupg.org/rP23753cfb03c61e9c6534c1410e470ab85babc05a) is released, this workaround can be changed to setting PINENTRY_KDE_USE_WALLET to a non-empty value.
