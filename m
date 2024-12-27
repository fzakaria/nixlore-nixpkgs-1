From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Fri, 27 Dec 2024 18:30:45 +0000
Message-ID: <364078.c2563937568@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2563937568
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not obvious to me how the credential mechanism is meant to work; which thing reads which files at what point? Is systemd aware of the mapping somehow?
