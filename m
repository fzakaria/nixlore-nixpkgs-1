From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-update does not work with tags
Date: Mon, 23 Dec 2024 05:22:22 +0000
Message-ID: <367562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367562
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am glad that there is a tag attribute now and r-ryantm is now auto replacing `refs/tags/${version}`, but this largely breaks nix-update-script as nix-update-script does not yet have support of `tag`. Upstream issue: https://github.com/Mic92/nix-update/issues/304

This largely breaks auto update as a lot of packages rely on nix-update.

So can we just fix this or hold off any treewide change replacing `rev = refs/tags` with `tag`?

CC: @Atemu @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367562
