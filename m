From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Mon, 07 Oct 2024 15:03:28 +0000
Message-ID: <333467.c2397187017@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2397187017
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the `util-linux` build is broken with

```
/nix/store/0kg70swgpg45ipcz3pr2siidq9fn6d77-coreutils-9.5/bin/mkdir: cannot create directory '/nix/store/2i21jv4iaacd2vylj5j3j1jv04a6fyhy-systemd-256.4/lib/tmpfiles.d': Permission denied /nix/store/0kg70swgpg45ipcz3pr2siidq9fn6d77-coreutils-9.5/bin/mkdir -p '/nix/store/56ikq0xkr7zhx4hmdx3053gg1kr4j7ff-util-linux-2.40.2-dev/include/uuid'
