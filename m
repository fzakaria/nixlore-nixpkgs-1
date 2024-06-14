From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bicep: update script is failing
Date: Fri, 14 Jun 2024 15:28:01 +0000
Message-ID: <319844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319844
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`bicep` update script errors when executed as:

> cp: cannot stat '/run/nixpkgs-update-worker/deps-bicep-VCI2Ty/home/.nuget/packages/*': No such file or directory

Logs: https://r.ryantm.com/log/bicep/2024-06-12.log

### Steps To Reproduce

1. nix-shell maintainers/scripts/update.nix --argstr package bicep
2. Check logs at: https://r.ryantm.com/log/bicep/

### Expected behavior
Update script should not error. It should update package.

### Additional context
* An update for bicep 0.28.1 is available.

### Notify maintainers

CC @khaneliman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319844
