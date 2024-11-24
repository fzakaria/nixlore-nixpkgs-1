From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lan-mouse:_0.9.1_=E2=86=92_0.10.0?=
Date: Sun, 24 Nov 2024 20:27:38 +0000
Message-ID: <358745.r2456787439@nixpkgs.nixlore.dev>
In-Reply-To: <358745@nixpkgs.nixlore.dev>
References: <358745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358745#pullrequestreview-2456787439
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review decided not to work here today, but, I built it without issues in my machines:

```
╰─λ nix build 'github:samueltardieu/nixpkgs/push-suxxzrtzwnmm#lan-mouse' --no-link --print-out-paths
/nix/store/17sddinfsazy8zmy4d6vm9ri5siszwh0-lan-mouse-0.10.0
╰─λ uname -om
x86_64 GNU/Linux
```

```
╰─λ nix build 'github:samueltardieu/nixpkgs/push-suxxzrtzwnmm#lan-mouse' --no-link --print-out-paths
/nix/store/sa9nki734dyb57bhiqih183fdnxh5kdq-lan-mouse-0.10.0
╰─λ uname -om
Darwin arm64
```

```
╰─λ nix build 'github:samueltardieu/nixpkgs/push-suxxzrtzwnmm#lan-mouse' --no-link --print-out-paths
/nix/store/hsm98vwpzg93qbn5983chsshznbisi52-lan-mouse-0.10.0
╰─λ uname -om
aarch64 GNU/Linux
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
