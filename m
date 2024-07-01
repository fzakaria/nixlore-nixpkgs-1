From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Nearly unreadable text in some panels
Date: Mon, 01 Jul 2024 09:15:48 +0000
Message-ID: <323296.c2199643480@nixpkgs.nixlore.dev>
In-Reply-To: <323296@nixpkgs.nixlore.dev>
References: <323296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323296#issuecomment-2199643480
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce in a VM with this minimal config:

```
{
    imports = [
      ./common/x11.nix
    ];

    services.xserver.enable = true;
    environment.systemPackages = with pkgs; [
      kdenlive
    ];
  }
```

So I'm pretty sure this is a non-KDE issue.
