From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Sun, 06 Apr 2025 21:25:30 +0000
Message-ID: <396644.c2781677959@nixpkgs.nixlore.dev>
In-Reply-To: <396644@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#issuecomment-2781677959
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like Undo crashes the app:

```
xdg-open: file 'PixiEditor' does not exist
fish: Job 1, './result/bin/pixieditor' terminated by signal SIGABRT (Abort)
```
