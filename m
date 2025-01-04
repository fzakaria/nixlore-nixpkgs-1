From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: cannot use secret SSIDs
Date: Sat, 04 Jan 2025 18:57:39 +0000
Message-ID: <370938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370938
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

New ext_password_backend secret management does not allow secret ssids

Since SSIDs are [always quoted](https://github.com/NixOS/nixpkgs/blob/6df24922a1400241dae323af55f30e4318a6ca65/nixos/modules/services/networking/wpa_supplicant.nix#L85) you cannot use "ext:secret_name" as an SSID since it is interpreted literally in quotes

Previously we could use secret SSIDs using the "@secret_name@" syntax


## Notify maintainers

@rnhmjoj 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370938
