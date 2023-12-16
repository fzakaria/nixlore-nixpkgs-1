From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.aiohappyeyeballs: init at 2.3.0, python311Packages.aiohomekit: 3.0.9 -> 3.1.0
Date: Sat, 16 Dec 2023 11:22:34 +0000
Message-ID: <274065.c1858793928@nixpkgs.nixlore.dev>
In-Reply-To: <274065@nixpkgs.nixlore.dev>
References: <274065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274065#issuecomment-1858793928
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This aioesphomeapi update broke the bluetooth scanner.

This would then be the changes for the [Bluetooth advertisement subscriptions](https://github.com/esphome/aioesphomeapi/pull/797).
