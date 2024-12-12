From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Systemd 257
Date: Thu, 12 Dec 2024 21:16:14 +0000
Message-ID: <356818.c2540028788@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818#issuecomment-2540028788
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Four of the systemd tests fail and all the rest succeed:

1. `nixosTests.systemd-boot.basic`
2. `nixosTests.systemd-boot.basicXbootldr`
3. `nixosTests.systemd-repart.after-initrd`
4. `nixosTests.systemd-repart.basic`
