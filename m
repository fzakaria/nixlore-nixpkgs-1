From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enlightenment session missing in GDM
Date: Thu, 27 Mar 2025 14:40:30 +0000
Message-ID: <369335.c2758318569@nixpkgs.nixlore.dev>
In-Reply-To: <369335@nixpkgs.nixlore.dev>
References: <369335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369335#issuecomment-2758318569
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you enabled enlightenment in your configuration?

```nix
    services.xserver.desktopManager.enlightenment.enable = true;
```

I encountered another issue: GDM is failing to start the X server. It happens with every window manager I try, including enlightenment, jwm, awesome, icewm, and windowmaker.
