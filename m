From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Implement runtime-substitution JSON format
Date: Sun, 03 Mar 2024 15:13:08 +0000
Message-ID: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This format allows an elegant and robust definition of settings which
are to be read from files or systemd credentials at runtime. Previous
solutions based on envsubst or similar brittle tooling had escaping
problems and no awareness of structured data.

We also apply this new format to make hedgedoc's configuration nicer, as an example.

## Things done

- [x] Built hedgedoc test on x86_64-linux
- [ ] Agree on what to call the formats and functions (the naming is definitely worth discussing)
- [ ] Work out a placement of the lib functions that makes sense (trivial.nix _probably_ isn't the right place?)
- [ ] Write release notes entry to explain the breakage in hedgedoc
- [ ] Write format tests and docs
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293034
base-commit: b2a792022212ce238cd204224fa60a7925f25d75
