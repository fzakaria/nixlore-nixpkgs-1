From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.5-1
Date: Thu, 07 Mar 2024 22:42:01 +0000
Message-ID: <294092.c1984685448@nixpkgs.nixlore.dev>
In-Reply-To: <294092@nixpkgs.nixlore.dev>
References: <294092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294092#issuecomment-1984685448
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this fails to build on `x86_64-linux` because it requires `libpython3.8.so.1.0`
