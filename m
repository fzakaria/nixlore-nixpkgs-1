From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dump1090: Web UI not functional
Date: Wed, 14 Feb 2024 01:33:57 +0000
Message-ID: <288695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288695
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The web UI for dump1090 doesn't seem to be working at all. I go to `localhost:8080` and am just greeted with Firefox saying "Failed to Connect".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install dump1090
2. Run it with `dump1090 --interactive --net`
3. Go to `localhost:8080`
4. Observe nothing being hosted

### Expected behavior
I was expecting a Web UI to appear with map of planes, etc...

### Notify maintainers
@earldouglas 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(usernamehere): `""`
 - nixpkgs: `/nix/store/5gc4ncnkzcgma8fl1qabm8v9kj7w68gl-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288695
