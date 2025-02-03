From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-drivers: 4.11.3 -> 4.12.1
Date: Mon, 03 Feb 2025 22:51:18 +0000
Message-ID: <378627.c2632358999@nixpkgs.nixlore.dev>
In-Reply-To: <378627@nixpkgs.nixlore.dev>
References: <378627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378627#issuecomment-2632358999
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone willing to try whether marking Kernel < 5.5 is still necessary? bc if it's working now, i think it'd just be a waste to pass.
```
    broken = stdenv.hostPlatform.isAarch64 || (lib.versionOlder kernel.version "5.5");
````
