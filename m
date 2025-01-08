From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Wed, 08 Jan 2025 06:57:36 +0000
Message-ID: <372034.c2576882973@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2576882973
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use:

```
xdg.portal.wlr.enable = lib.mkForce true;
```

as a workaround.
