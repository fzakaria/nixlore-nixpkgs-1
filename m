From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Wed, 02 Oct 2024 14:40:10 +0000
Message-ID: <345941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 libpqxx: 7.7.5 -> 7.9.2
    
Release: https://github.com/jtv/libpqxx/releases/tag/7.9.2
    
- split development output
- enable strictDeps  
- exclude postgres server files (uses lib/dev output instead)    
- migrate sha256 to hash
- meta: add changelog, downloadPage
- pkgs/by-name migration

Closes #279321 

## Notes on downstream breakage

- `apacheHttpdPackages.mod_tile`: flaky build, works on retry
- `python3Packages.python-mapnik`: #355713
- `t-rex`: #355705

All failures are accounted for.

## Status

This PR is ready for review/merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/345941
base-commit: 6377d6272e2170467f4473dd259699f46a88879b
