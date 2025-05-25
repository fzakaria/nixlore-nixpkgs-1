From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 25 May 2025 08:33:46 +0000
Message-ID: <394621.c2907691860@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#issuecomment-2907691860
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @james-atkins,

I just tested this but it does not seem to be related to the ts build issue I am having.

Also the warning is still present:

```sh
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
```
