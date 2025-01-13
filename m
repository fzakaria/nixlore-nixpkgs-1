From: "stfnx" <stfnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailwindcss packaging will probably break with v4.0
Date: Mon, 13 Jan 2025 06:33:29 +0000
Message-ID: <373376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373376
X-GitHub-Login: stfnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hello,
I tried to package the [v4.0.0-beta.9](https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.0.0-beta.9) version of tailwindcss in my private Flake for myself because I wanted to try it out.
For this I took the nixpkgs' [tailwindcss.nix](https://github.com/NixOS/nixpkgs/blob/bffc22eb12172e6db3c5dde9e3e5628f8e3e7912/pkgs/development/tools/tailwindcss/default.nix) of v3.x as a base and went from there.

It seems that from v4.x onwards, `autoPatchelfHook` will be required - this was not the case for v3.x
Nonetheless I couldn't get it to work.

More details I've already posted in the forum [here](https://discourse.nixos.org/t/add-dynamically-linked-binary-to-devshell/58655).

@adamcstephens you're listed as the maintainer. Just wanted to let you know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373376
