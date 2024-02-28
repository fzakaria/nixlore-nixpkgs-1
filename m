From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Wed, 28 Feb 2024 17:58:44 +0000
Message-ID: <291868.c1969541482@nixpkgs.nixlore.dev>
In-Reply-To: <291868@nixpkgs.nixlore.dev>
References: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868#issuecomment-1969541482
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I would say this isn't a NixOS bug, or at least isn't one related to `networking.networkmanager.ensureProfiles.profiles` since it gets rendered correctly. Did you try diffing you and your colleague's  nmconnection file? 

You can also try reading through the [nm reference manual](https://www.networkmanager.dev/docs/api/latest/nm-settings-nmcli.html)
Where it lists some conditions:
> When "method" is set to "auto" and this property to TRUE, automatically configured name servers and search domains are ignored and only name servers and search domains specified in the "dns" and "dns-search" properties, if any, are used.
