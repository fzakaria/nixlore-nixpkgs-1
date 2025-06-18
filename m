From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/users: `initialPassword` and `password` behave the same
Date: Wed, 18 Jun 2025 03:45:00 +0000
Message-ID: <417727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `mutableUsers = false`, they are documented to behave the same way.
When `mutableUsers = true`, setting `password` does not override a password previously set with `initialPassword` or that was set manually.
The same goes for their hashed versions.
What's the point of keeping around both options?
cc @infinisil @SuperSandro2000 @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417727
