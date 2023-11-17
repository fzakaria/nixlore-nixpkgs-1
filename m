From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc: enable split sections for windows
Date: Fri, 17 Nov 2023 10:28:44 +0000
Message-ID: <268080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268080
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain versions of GHC [now support](https://www.haskell.org/ghc/blog/20231110-ghc-9.4.8-released.html) `-split-sections` for the windows backend. Investigate whether we can enable this in our windows-targeting cross backends.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268080
