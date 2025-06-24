From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 24 Jun 2025 22:13:16 +0000
Message-ID: <313013.c3002031470@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3002031470
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Failed to preload executable!
SDL Video Driver: x11
fish: Job 1, 'Zelda64Recompiled' terminated by signal SIGSEGV (Address boundary error)
```

Well there goes that theory. Why is it an issue now? :thinking: 

It does actually manage to open a Window now, though it closes just as quickly.
