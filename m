From: "tannerlegvold" <tannerlegvold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_anydesk_6.3.2_=E2=86=92_6.3.3?=
Date: Mon, 30 Sep 2024 15:02:39 +0000
Message-ID: <344558.c2383462662@nixpkgs.nixlore.dev>
In-Reply-To: <344558@nixpkgs.nixlore.dev>
References: <344558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344558#issuecomment-2383462662
X-GitHub-Login: tannerlegvold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run this snippet in the terminal
```
NIXPKGS_ALLOW_UNFREE=1 nix run --extra-experimental-features 'flakes nix-command' --impure github:nixos/nixpkgs/ccc4ef55e3a40f3bcd92396a8ba932a13071cfca#anydesk
```
it should download and run AnyDesk 6.3.3. Its what I've been using and will use until the package is in nixpkgs unstable.
