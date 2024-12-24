From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Tue, 24 Dec 2024 18:14:08 +0000
Message-ID: <366956.c2561331621@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#issuecomment-2561331621
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you built it yourself? The build process and the dependency (`undmg`) can be run cross-platform, but it fails to unpack on my NixOS (`x86_64-linux`) laptop.

@ofborg build thorium
