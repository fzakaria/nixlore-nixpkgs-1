From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex-desktop: Unable to find /usr/share/libdrm/amdgpu.ids
Date: Sat, 02 Nov 2024 21:58:44 +0000
Message-ID: <353227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353227
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A few users of plex-desktop have reported that the app fails to launch under certain circumstances when it can't find `/usr/share/libdrm/amdgpu.ids`.

I expect we can fix this by [adding `libdrm` to the list of target packages in `buildFHSEnv`,](https://github.com/detroyejr/nixpkgs/commit/af1c63445618013230711ebe86d1440e3d74f7d6) but I haven't been able to test this since I'm not experiencing this issue myself. If you're having this problem, let me know and we can try to get this fixed.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353227
