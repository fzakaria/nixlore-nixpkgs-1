From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: fix/remove broken symlinks
Date: Fri, 31 Jan 2025 14:35:43 +0000
Message-ID: <378286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378286
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #370750 broken symlinks are reported and break the build.

I would prefer to fix the symlinks to eptex,ptex,uptex and ptex/bin/pbibtex,pdvitype,ppltotf,ptftopl but I could not easily find the right files.

Some other symlinks are fixed by copying their `share/texmf-dist/scripts` directory. Not sure if that is correct as it previously nuked that entire directory.

## Things done

- Built on platform(s)
  - [x] x86_64-linux: `texliveSmall`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378286
base-commit: 2c41f07e441dea01e0435c5ec5bee1b916556bcc
