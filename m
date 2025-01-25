From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: investigate using hashes from API to speed up update.sh
Date: Sat, 25 Jan 2025 20:12:29 +0000
Message-ID: <376791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376791
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2612498547 by @nbraud 
```md
Since upstream's API provides a source hash, it might be nicer to update based on those:

* it's easier to check that the version in nixpkgs is the one released by upstream ;
* the update itself would be much quicker as it doesn't require downloading all the files.
```

This is a tracking bug for that enhancement.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376791
