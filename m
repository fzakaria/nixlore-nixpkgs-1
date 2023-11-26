From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osu-lazer-bin: remove `version` from `name`
Date: Sun, 26 Nov 2023 20:31:26 +0000
Message-ID: <270251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270251
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package includes the version in the name. This means users must change name predicates (i.e. allowUnfreePredicate) for each version change. This was confirmed to be undesirable here: https://github.com/NixOS/nixpkgs/pull/222118#discussion_r1367480657. I guess we just forgot to remove it.

CC @stepbrobd @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270251
