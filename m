From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: documentation/lib: `lib.attrsets.unionOfDisjoint` is documented confusingly
Date: Fri, 30 May 2025 22:00:53 +0000
Message-ID: <412490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412490
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mention of `z` here seems unnecessary and confusing. Unless there are observable differences(?), it seems like its just an implementation detail.
```
`unionOfDisjoint x y` is equal to `x // y // z` where the
attrnames in `z` are the intersection of the attrnames in `x` and
`y`, and all values `assert` with an error message.  This
operator is commutative, unlike (//).
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412490
