From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gotools conflicts with sox
Date: Tue, 19 Dec 2023 11:41:30 +0000
Message-ID: <275392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275392
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After #273865 the gotools package now has a `play` binary that provides a playground. When I was using gotools as well as sox using home-manager, I got this:

```
error: collision between `/nix/store/s388xvv6zdhf5df236jgm28rb3srx1lb-gotools-0.16.1/bin/play' and `/nix/store/i0mjzgv9yv4qar7ixncmdssm9zrw9jg6-sox-unstable-2021-05-09/bin/play'
```

Should we include "play" in gotools? 

### Notify maintainers

cc @danderson @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275392
