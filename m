From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dhcpcd: fix typo in documentation
Date: Thu, 03 Apr 2025 08:15:01 +0000
Message-ID: <395697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395697
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manpage of dhcpcd says:

>If any interface reports a working carrier then dhcpcd will try to obtain a lease before forking to the background, otherwise it will fork right away.

## Things done

Nothing, it's a typo…

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395697
base-commit: 263b560debe2c54648eab1eb17ad7c25b224a623
