From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add playwright version
Date: Mon, 03 Feb 2025 05:44:01 +0000
Message-ID: <354796.c2630027616@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796#issuecomment-2630027616
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, I'm a bit new to `nix` and `home-manager`. How are you supposed to configure this so `aider` has access to `playwright`?
> 
> I have `home-manager` setup with:
> 
> ```nix
> packages = with pkgs; [
>       aider-chat.withPlaywright
>       chromium
>       python3Packages.playwright
>     ];
> ```
> 
> I've tried it with different combinations of the above, but whenever I invoke the `/web` command within aider, it asks me if I want to install `playwright`. Am I supposed to be setting this up differently? Thanks.

@johnkferguson Having the same issue, did you solve this? Thanks for help.
