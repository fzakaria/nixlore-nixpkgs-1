From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPi: embiggen, again
Date: Mon, 01 Apr 2024 08:52:10 +0000
Message-ID: <300644.c2029428925@nixpkgs.nixlore.dev>
In-Reply-To: <300644@nixpkgs.nixlore.dev>
References: <300644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300644#issuecomment-2029428925
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On that note, should we convert board-specific targets and use `rpi_arm64_defconfig` so that a single binary/package works on all 64-bit Raspberry Pi boards?
