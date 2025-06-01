From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: make tomlFormat.generate convert nix multiline string into toml multiline string instead of simple string
Date: Sun, 01 Jun 2025 22:29:38 +0000
Message-ID: <413061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413061
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Currently, `tomlFormat.generate` convert nix multiline string `''` into toml string `"` instead of multiline string `"""`. If the multiline string were preserved, that would fix the following issue I have with the home-manager jujutsu module and avoid adding a `extraConfig` attribute.

https://github.com/nix-community/home-manager/issues/7099

I look a little bit at the code, but it run an external command to do the conversion, and I'm not sure what would be the best way to fix this part of the conversion.

Thanks :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413061
