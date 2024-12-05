From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: filebeat unussable with different output method
Date: Thu, 05 Dec 2024 00:43:32 +0000
Message-ID: <361920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361920
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is default option for the outputs which I do not believe there is any way to remove. You can not use any other output method.

You will get the following `error more than one namespace configured accessing 'output'`.

My suggestion remove the default?

https://github.com/NixOS/nixpkgs/blame/55d15ad12a74eb7d4646254e13638ad0c4128776/nixos/modules/services/logging/filebeat.nix#L135

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361920
