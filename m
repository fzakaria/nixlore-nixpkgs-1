From: "johnkferguson" <johnkferguson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add playwright version
Date: Thu, 28 Nov 2024 15:08:46 +0000
Message-ID: <354796.c2506331491@nixpkgs.nixlore.dev>
In-Reply-To: <354796@nixpkgs.nixlore.dev>
References: <354796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354796#issuecomment-2506331491
X-GitHub-Login: johnkferguson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm a bit new to `nix` and `home-manager`. How are you supposed to configure this so `aider` has access to `playwright`?

I have `home-manager` setup with:

```nix
packages = with pkgs; [
      aider-chat.withPlaywright
      chromium
      python3Packages.playwright
    ];
```

I've tried it with different combinations of the above, but whenever I invoke the `/web` command within aider, it asks me if I want to install `playwright`. Am I supposed to be setting this up differently? Thanks.
