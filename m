From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: <https://search.nixos.org/options> does not show related packages
Date: Tue, 11 Mar 2025 08:23:51 +0000
Message-ID: <388922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388922
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/52e3095f6d812b91b22fb7ad0bfc1ab416453634/nixos/modules/services/x11/xserver.nix#L314

I suggest that the `services.xserver.videoDrivers` option’s documentation say from where these driver names are to be chosen. For example, [it seems I ought to use a driver named “i915g”](https://github.com/NixOS/nixpkgs/issues/388300#issuecomment-2713116111), but I have no idea whether that means I ought to put `"i915g"` in this option or whether that will mess things up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388922
