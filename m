From: "sollniss" <sollniss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kvantum qt style breaks plasma6
Date: Sat, 15 Nov 2025 13:41:53 +0000
Message-ID: <359129.c3536500964@nixpkgs.nixlore.dev>
In-Reply-To: <359129@nixpkgs.nixlore.dev>
References: <359129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359129#issuecomment-3536500964
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the `platformTheme` to `kde` also does seem to crash plasma.

```nix
services.desktopManager.plasma6.enable = true;
qt = {
  enable = true;
  platformTheme = "kde";
};
```
