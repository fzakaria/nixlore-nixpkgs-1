From: "Robitx" <Robitx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hash mismatch libzip
Date: Tue, 24 Sep 2024 22:10:40 +0000
Message-ID: <344315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344315
X-GitHub-Login: Robitx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/d84fc5fe9a2be5180c2a7dc037619959f8ce43ed/pkgs/development/libraries/libzip/default.nix#L28-L35

hitting 
```
         specified: sha256-4ksbXEM8kNvs3wtbIaXLEQNSKaxl0es/sIg0EINaTHE=
            got:    sha256-4yjosuvVN/kPmmBtxxVXjOWrI3hdKJPQZrqL6BztZo8=
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344315
