From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.warp-systemd: drop jailbreak
Date: Mon, 10 Feb 2025 21:28:59 +0000
Message-ID: <376755.c2649281448@nixpkgs.nixlore.dev>
In-Reply-To: <376755@nixpkgs.nixlore.dev>
References: <376755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376755#issuecomment-2649281448
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem are these bounds now:
```
network >=3.1 && <3.2, warp >=3.2.0 && <3.4
```
