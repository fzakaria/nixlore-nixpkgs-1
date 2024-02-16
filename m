From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxel: init at 2.0.7
Date: Fri, 16 Feb 2024 22:06:05 +0000
Message-ID: <276354.c1949401807@nixpkgs.nixlore.dev>
In-Reply-To: <276354@nixpkgs.nixlore.dev>
References: <276354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276354#issuecomment-1949401807
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276354` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pyxel
- pyxel.dist
```
pyxel> 📦 Built wheel for abi3 Python ≥ 3.7 to target/wheels/pyxel-2.0.1-cp37-abi3-linux_x86_64.whl
pyxel> mv: missing destination file operand after 'dist/'
pyxel> Try 'mv --help' for more information.
```
