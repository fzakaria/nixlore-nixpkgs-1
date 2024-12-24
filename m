From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Tue, 24 Dec 2024 17:51:23 +0000
Message-ID: <367971.c2561320739@nixpkgs.nixlore.dev>
In-Reply-To: <367971@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#issuecomment-2561320739
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Also i think you can change your meta to : 
```
meta = {
    description = "WSJT-X fork, primarily focused on automation and enhanced functionality";
    homepage = "https://sourceforge.net/projects/wsjt-z/";
    license = lib.licenses.gpl3;
    platforms = platforms.linux;
    maintainers = with lib.maintainers; [ scd31 ];
    mainProgram = "wsjtz";
  };
```

Best Regards
