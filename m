From: "jee-mj" <jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hash mismatch in fixed-output derivation
Date: Thu, 05 Dec 2024 01:35:43 +0000
Message-ID: <361931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361931
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/55d15ad12a74eb7d4646254e13638ad0c4128776/pkgs/applications/audio/mixxx/default.nix#L66

```
         specified: sha256-foY4K1rSth0GUjM1xpctI3fpavVjGoPMnRN2tT4Lsqg=
            got:    sha256-YfpFRLosIIND+HnZN+76ZY0dQqEJaFkWZS84gZOCdfc=
```

https://github.com/mixxxdj/mixxx/releases/tag/2.4.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361931
