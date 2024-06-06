From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: abc-verifier should use `MIT-Modern-Variant` license
Date: Thu, 06 Jun 2024 12:03:32 +0000
Message-ID: <317725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317725
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
abc-verifier currently has its license set to the MIT license; however, that isn't what it's licensed under. It's licensed under a custom license: https://github.com/berkeley-abc/abc/blob/806a996b88f57d7d307d3e3e528513b66d101f8c/copyright.txt

I'm guessing `lib.licenses.free` would be the appropriate license to use here?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Observe license in abc-verifier package definition: https://github.com/NixOS/nixpkgs/blob/58016e15260ea77ae3c8b8b05aa13dcc94ab4df6/pkgs/applications/science/logic/abc/default.nix#L34
2. Observe license at https://github.com/berkeley-abc/abc/blob/806a996b88f57d7d307d3e3e528513b66d101f8c/copyright.txt
3. See that they don't match.

### Expected behavior
The license in ABC's metadata should match its actual license.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@thoughtpolice @Luflosi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/liam/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317725
