From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: edl: package includes proprietary vendor binaries, yet is not marked unfree
Date: Wed, 16 Oct 2024 00:07:10 +0000
Message-ID: <348931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348931
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The vast majority of [loaders in the `edl` package](https://github.com/bkerler/Loaders/) are of unknown origin, and were not provided "under license" for use for the project.

The package should have been licensed as unfree.

The NixOS cache now is holding hundreds of unlicensed proprietary, binaries. It *probably* should be cleaned given the number of intellectual property holders involved.

I'm filing the issue as a courtesy.

¯\\\_(ツ)\_/¯

(oh, also, the license of the project changed since back then.)

### Notify maintainers

@lorenz @xddxdd 

also @SuperSandro2000  who merged in #216708.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348931
