From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Fri, 22 Nov 2024 08:56:32 +0000
Message-ID: <349714.c2493231709@nixpkgs.nixlore.dev>
In-Reply-To: <349714@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#issuecomment-2493231709
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
meta = {
    description = "Status monitor for the desktop";
    homepage = "https://nagstamon.de/";
    changelog = "https://github.com/HenriWahl/Nagstamon/releases/tag/v${version}";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [
      pSub
      liberodark
    ];
    mainProgram = "nagstamon.py";
    badPlatforms = platforms.darwin; # Here
  };
}
```

Strangely that is not visible in the PR actually.
