From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: use unique path for devicetree blob
Date: Wed, 21 Aug 2024 22:00:42 +0000
Message-ID: <336263.c2303081899@nixpkgs.nixlore.dev>
In-Reply-To: <336263@nixpkgs.nixlore.dev>
References: <336263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336263#issuecomment-2303081899
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I realized we can use `builtins.storeDir` to detect the case where /nix/store is _not_ the store dir, allowing us to not use regex!
