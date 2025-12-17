From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 17 Dec 2025 00:18:46 +0000
Message-ID: <406725.c3663009925@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3663009925
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any insight about why meshnet is not supported?

@andersonjoseph , meshnet requires dependencies such as `libtelio`, related discussion from Jun 13th to 18th above:

- https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2971505476
- https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2985538661
