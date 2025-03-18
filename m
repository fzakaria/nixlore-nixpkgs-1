From: "mgord9518" <mgord9518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [enhancement] zig.hook build printing
Date: Tue, 18 Mar 2025 16:24:31 +0000
Message-ID: <391010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391010
X-GitHub-Login: mgord9518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is currently, zig.hook spams hundreds of newlines while building due to its build graph, this leads to a subpar build output. To prevent this, `TERM=dumb` should be set, and `--verbose` should be appended to the `zig build` command

I've tested this on a local derivation but I'm unsure how to actually apply it to the existing hook, which is why I haven't sent a PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391010
