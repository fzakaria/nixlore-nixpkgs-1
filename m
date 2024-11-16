From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Surrealist_2.1.6_=E2=86=92_3.0.8?=
Date: Sat, 16 Nov 2024 09:04:00 +0000
Message-ID: <356316.c2480486576@nixpkgs.nixlore.dev>
In-Reply-To: <356316@nixpkgs.nixlore.dev>
References: <356316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356316#issuecomment-2480486576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives you a starting point:

```
$ git clone https://github.com/NixOS/nixpkgs
$ cd nixpkgs
$ nix-shell -p nix-update --run 'nix-update --build --commit surrealist'
```

If it still fails to build you can try to fix it and try building again with:

```
nix-build -A surrealist
```
