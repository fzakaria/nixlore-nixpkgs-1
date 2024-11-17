From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVINO stdenv causes glibstdc++ dynamic link issues
Date: Sun, 17 Nov 2024 10:20:53 +0000
Message-ID: <356681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356681
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These lines make it impossible to build openvino with NPU support in nixpkgs
https://github.com/NixOS/nixpkgs/blob/837ed96b9748a8576ea99c3845cc00947ec075fa/pkgs/by-name/op/openvino/package.nix#L2
https://github.com/NixOS/nixpkgs/blob/837ed96b9748a8576ea99c3845cc00947ec075fa/pkgs/by-name/op/openvino/package.nix#L39

see
https://github.com/NixOS/nixpkgs/issues/348739

CC @tfmoraes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356681
