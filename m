From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM not localized when using Plasma 6
Date: Sun, 23 Jun 2024 10:37:00 +0000
Message-ID: <321520.c2184937842@nixpkgs.nixlore.dev>
In-Reply-To: <321520@nixpkgs.nixlore.dev>
References: <321520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321520#issuecomment-2184937842
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did you configure/install sddm?

Very minimally, and similar to Daviteusz:

```nix
services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
};
services.desktopManager.plasma6.enable = true;
```
