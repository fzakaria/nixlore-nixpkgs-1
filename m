From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 28 Mar 2025 11:02:25 +0000
Message-ID: <393359.c2761021399@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2761021399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Haskell:

- [x] Finish the upgrade to GHC 9.8 #371032 
- [ ] Announce and implement a new GHC deprecation policy (which would initially add deprecation warnings for some GHCs in 25.05)

There are some other important topics, e.g. static TemplateHaskell for GHC >= 9.6, getting rid of the LLVM 12 dependency, but given our current maintainer bandwidth and lack of a crystal clear path forward, I'd look at 25.11 for those. If they get done it'd be nice, but they aren't regressions so progress isn't absolutely necessary.
