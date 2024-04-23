From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tabby: support vulkan backend and consider defaulting to it
Date: Tue, 23 Apr 2024 02:27:49 +0000
Message-ID: <306157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306157
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using tabby is complicated by needing a different configuration depending on the hardware and versions of kernel modules in use on the host machine.

tabby recently gained support for a vulkan backend which cares much less about having specific versions of nvidia or AMD kernel modules and supports both vendors with one build.

Making the vulkan backend the default once it's supported would be neat!

I tried it out with this [modified tabby/default.nix](https://github.com/LunNova/nixos-configs/blob/68d17af7441e75fd70c82ec8db7e909e063cff9a/packages/tabby/default.nix) and it seems to work but I made a mess of the cuda/rocm support in the process.

cc @ghthor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306157
