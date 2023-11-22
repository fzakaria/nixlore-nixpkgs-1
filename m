From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Announce of deprecation: `nixos/tests/common/ec2.nix`
Date: Wed, 22 Nov 2023 17:05:29 +0000
Message-ID: <269241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269241
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This piece of "common reusable logic" is used AFAIK in openstack image and image-contents, this is a warning to move away from the deprecated start-command API for testing disk images.

The idea is to work with test framework maintainers to figure out a solution forward regarding testing disk images inside of Nixpkgs.

### Notify maintainers

@nlewo @thefloweringash @leon-sony @nikstur

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269241
