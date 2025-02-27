From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Thu, 27 Feb 2025 08:49:55 +0000
Message-ID: <385348.c2687284997@nixpkgs.nixlore.dev>
In-Reply-To: <385348@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#issuecomment-2687284997
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, what's the default hostname if we don't specify any configure time option? Do we need to set anything here?

As per the description of `networking.dhcpcd.setHostname`, the default hostnames still include `localhost` and the empty string. With `--with-default-hostname=nixos` we only add one more.
