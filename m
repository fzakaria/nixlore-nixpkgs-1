From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Vulkan unavailable in projects regardless of forcing it with launch parameters or adjusting project settings
Date: Sun, 02 Mar 2025 04:06:04 +0000
Message-ID: <386291.c2692546071@nixpkgs.nixlore.dev>
In-Reply-To: <386291@nixpkgs.nixlore.dev>
References: <386291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386291#issuecomment-2692546071
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to test it in your system config specifically, you can use `.override`: https://github.com/huantianad/nixos-config/blob/99f9bc4fb7aa128165878753dd4af7c343089d0c/modules/dev/unity.nix#L19-L25

If you're getting the error about non-free packages when trying to `nix build` or `nix run` or whatever, have you tried setting the env variable and passing `--impure?`

(dw if you can't get it working btw, I can do the PR myself easily, just wanted to give some advice)
