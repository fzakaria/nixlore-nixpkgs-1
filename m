From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should options mentioned in old release notes have to be up to date?
Date: Tue, 25 Feb 2025 17:59:46 +0000
Message-ID: <385073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385073
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our CI verifies that option names mentioned in release notes actually exist and fails if they don't. For the current release notes, this makes sense of course but should older release notes really also be considered?

Old release notes are historical documents IMHO and there should therefore not exist an expectation of currentness for them.

I feel like needing to update them is an unnecessary maintenance burden for very little benefit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385073
