From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mpv:_restore_non=E2=80=90obsolete_Swift_library?= =?utf-8?q?_path_hack?=
Date: Mon, 18 Nov 2024 09:57:00 +0000
Message-ID: <356909.c2482475083@nixpkgs.nixlore.dev>
In-Reply-To: <356909@nixpkgs.nixlore.dev>
References: <356909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356909#issuecomment-2482475083
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
$ nix build -f . mpv-unwrapped
$ nix path-info --closure-size --human-readable result/
/nix/store/4krl53y85p1l7hf4q2rvv947cjxz92dq-mpv-0.39.0	  3.0G
```

After:

```
$ nix build -f . mpv-unwrapped
$ nix path-info --closure-size --human-readable result/
/nix/store/rlpzagahc0snscs7ai5015a2bnslqmzv-mpv-0.39.0	  1.7G
```
