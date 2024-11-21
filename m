From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Thu, 21 Nov 2024 23:40:27 +0000
Message-ID: <349714.c2492573667@nixpkgs.nixlore.dev>
In-Reply-To: <349714@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#issuecomment-2492573667
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I dont have wayland sorry but i think this can be fixed.

With 

```
buildInputs = [
    qt6Packages.qtmultimedia
    qt6Packages.qtbase
    qt6Packages.qtsvg
    qt6Packages.qtwayland  # Add This
  ];
```

Best Regards
