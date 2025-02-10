From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimix-icon-theme
Date: Mon, 10 Feb 2025 09:47:07 +0000
Message-ID: <380439.c2647461350@nixpkgs.nixlore.dev>
In-Reply-To: <380439@nixpkgs.nixlore.dev>
References: <380439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380439#issuecomment-2647461350
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay disabling the check for anyone looking for a quick fix

```nix
final: prev: {
  vimix-icon-theme = prev.vimix-icon-theme.overrideAttrs {
    dontCheckForBrokenSymlinks = true;
  };
};
```
