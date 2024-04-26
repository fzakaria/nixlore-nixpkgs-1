From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.5-1
Date: Fri, 26 Apr 2024 20:02:09 +0000
Message-ID: <294092.c2080044509@nixpkgs.nixlore.dev>
In-Reply-To: <294092@nixpkgs.nixlore.dev>
References: <294092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294092#issuecomment-2080044509
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also remove the platforms that fail to build (`{aarch64,x86_64}-linux`?) and merge this as-is, then fix it in a different pr. I don't know what's generally preferred though.
