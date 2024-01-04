From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: reorganize everything, use common updater scripts, actually update
Date: Thu, 04 Jan 2024 04:26:15 +0000
Message-ID: <277526.c1876293643@nixpkgs.nixlore.dev>
In-Reply-To: <277526@nixpkgs.nixlore.dev>
References: <277526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277526#issuecomment-1876293643
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea how I can replicate what I used to use? I want yuzu, I want custom mesa, I don't want to compile qt.

```
    (pkgs.yuzuPackages.early-access.override { qtwebengine = null; }).overrideAttrs (old: {
      cmakeFlags = old.cmakeFlags ++ [ "-DYUZU_USE_QT_WEB_ENGINE=OFF" ];
    });
```

:pray:
