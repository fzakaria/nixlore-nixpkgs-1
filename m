From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.netbox-bgp: init at 0.14.0
Date: Sun, 19 May 2024 11:17:36 +0000
Message-ID: <312861.c2119197874@nixpkgs.nixlore.dev>
In-Reply-To: <312861@nixpkgs.nixlore.dev>
References: <312861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312861#issuecomment-2119197874
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can we handle minimal required netbox version?

> **Compatibility**
> NetBox 3.4 >= 0.9.0
> NetBox 3.5 >= 0.10.0
> NetBox 3.6 >= 0.11.0
> NetBox 3.7 >= 0.12.0
> NetBox 4.0 >= 0.13.2

Currently, I have chosen version 0.11.1 as the default to maintain compatibility with NetBox 3.6, which is the current stable version for nixos-23.11.
