From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: should not try to autoupdate
Date: Wed, 23 Apr 2025 23:31:15 +0000
Message-ID: <401086.c2825762037@nixpkgs.nixlore.dev>
In-Reply-To: <401086@nixpkgs.nixlore.dev>
References: <401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401086#issuecomment-2825762037
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at #401264 @timon-schelling - I tried your `substituteInPlace` but that update script still ran 😦 

```
andy@nixos ~/.c/beepertexts-updater [3]> ll -R
drwxr-xr-x - andy 23 Apr 16:27 pending

./pending:
.rwxr-xr-x 191M andy 23 Apr 16:27 Beeper-4.0.640.AppImage
.rw-r--r--  169 andy 23 Apr 16:27 update-info.json
```

from my logs:
```
   9   │ [log] [2025-04-23T23:27:04.900Z] [Updates] [checkForUpdates] checking for updates (automatic? true)
  10   │ [log] [2025-04-23T23:27:04.904Z] [Updates] [Event] checking-for-update
  11   │ [log] [2025-04-23T23:27:05.466Z] [Updates] [Event] update-available
```
