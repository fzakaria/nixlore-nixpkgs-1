From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDENetwork-Filesharing does not work as expected, share tab added but never loads
Date: Sun, 10 Nov 2024 15:58:27 +0000
Message-ID: <355008.c2466788273@nixpkgs.nixlore.dev>
In-Reply-To: <355008@nixpkgs.nixlore.dev>
References: <355008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355008#issuecomment-2466788273
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-hardware profiles should not be relevant here. I'm guessing you just need to enable Samba, and I'm guessing we should do that by default.
