From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Vulkan unavailable in projects regardless of forcing it with launch parameters or adjusting project settings
Date: Sun, 02 Mar 2025 16:59:49 +0000
Message-ID: <386291.c2692816160@nixpkgs.nixlore.dev>
In-Reply-To: <386291@nixpkgs.nixlore.dev>
References: <386291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386291#issuecomment-2692816160
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you want to test it in your system config specifically, you can use `.override`: https://github.com/huantianad/nixos-config/blob/99f9bc4fb7aa128165878753dd4af7c343089d0c/modules/dev/unity.nix#L19-L25
> > If you're getting the error about non-free packages when trying to `nix build` or `nix run` or whatever, have you tried setting the env variable and passing `--impure?`
> > (dw if you can't get it working btw, I can do the PR myself easily, just wanted to give some advice)
> 
> I tried passing the environment variable, even with an export. Haven't tried --impure.
> 
> I will give the override a try once I get back to my PC (it's late), but I can confirm that the commands I listed earlier does result in Vulkan working.

Okay, as an update, that override works.
