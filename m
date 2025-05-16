From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] screen: 4.9.1 -> 5.0.0
Date: Fri, 16 May 2025 14:45:58 +0000
Message-ID: <407632.c2886934749@nixpkgs.nixlore.dev>
In-Reply-To: <407632@nixpkgs.nixlore.dev>
References: <407632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407632#issuecomment-2886934749
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

screen 5.0 includes breaking changes, some commands have been removed

```
* Removed commands:
   - time
   - debug
   - password
   - maxwin
   - nethack
```

https://lists.gnu.org/archive/html/info-gnu/2024-08/msg00004.html

I'm not sure this was OK to backport to stable.
