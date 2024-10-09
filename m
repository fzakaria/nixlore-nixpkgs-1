From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use Signal-Desktop because it's outdated.
Date: Wed, 09 Oct 2024 11:43:02 +0000
Message-ID: <347465.c2402090128@nixpkgs.nixlore.dev>
In-Reply-To: <347465@nixpkgs.nixlore.dev>
References: <347465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347465#issuecomment-2402090128
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing a

```bash
  sudo nix-channel --update
  sudo nixos-rebuild switch --upgrade
```

I still don't seem to have the latest Signal. Has this been fixed at all? Am i missing something?

Even [here](https://search.nixos.org/packages?channel=24.05&show=signal-desktop&from=0&size=50&sort=relevance&type=packages&query=signal-desktop) it still shows 7.26
