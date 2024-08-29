From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Thunderbird Beta and Nightly
Date: Thu, 29 Aug 2024 02:24:38 +0000
Message-ID: <338083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338083
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Would like Thunderbird beta and nightly capabilities similar to how Firefox derivatives work with NixOS, using the commands below. If we can get the same implementation but for Thunderbird, that would be great.

```
programs.firefox.enable = true;
programs.firefox.package = pkgs.latest.firefox-nightly-bin;
```

**Metadata**

* homepage URL: https://thunderbird.net
* source URL: https://github.com/thunderbird
* license: Mozilla Public License (MPL) 2.0.
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338083
