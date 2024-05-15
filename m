From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 15:08:31 +0000
Message-ID: <311971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/k3s: gracefully stopping containers on shutdown by default

~~fix data corruption on shutdown~~

~~Fixes #255783~~

CC @yajo @euank @Mic92 @wrmilling @KyleSanderson

Pending:
- Gracefully stopping containers on shutdown.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311971
base-commit: ec2f5e1cb9f8ceda3529e03807eec41fbeabace3
