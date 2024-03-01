From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vamp-plugin-sdk maintainer probably nuked releases from his personal account ?
Date: Fri, 01 Mar 2024 21:11:23 +0000
Message-ID: <292659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292659
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vamp-plugin-sdk's repository doesn't contain the releases linked on nixpkgs

### Additional context
```nix
vamp-plugin-sdk = prev.vamp-plugin-sdk.overrideAttrs (attrs: {
                                             src = pkgs.fetchFromGitHub {
                                               owner = "vamp-plugins";
                                               repo = "vamp-plugin-sdk";
                                               rev = "vamp-plugin-sdk-v${prev.vamp-plugin-sdk.version}";
                                               sha256 = "1lhmskcyk7qqfikmasiw7wjry74gc8g5q6a3j1iya84yd7ll0cz6";
                                             };
                                           });
```
this repository actually still has the releases.
the metadata in nixpkgs is https://github.com/NixOS/nixpkgs/blob/6c2d774353b67d381de0c4a44acffd29edf865ec/pkgs/development/libraries/audio/vamp-plugin-sdk/default.nix#L11

### Notify maintainers
@NickCao 
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292659
