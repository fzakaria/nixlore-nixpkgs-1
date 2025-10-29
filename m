From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Wed, 29 Oct 2025 08:11:16 +0000
Message-ID: <385497.c3460295219@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-3460295219
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this. Running COSMIC DE & COSMIC greeter. Effectively:

```
{
  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.cosmic.enable = true;
  services.kmscon = {
    enable = true;
    hwRender = true;
  };
}
```

I've been running it this way for months and have not noticed any issues.
