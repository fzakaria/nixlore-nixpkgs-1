From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Sun, 22 Dec 2024 01:05:11 +0000
Message-ID: <362525.c2558287819@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2558287819
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I may have sameish issue. Something related to `steamwebhelper` but steamwebhelper error like you have just don't appear (that's probably hardened memory allocator which I use) (+ before this issue, steam would randomly stop open it's main window which uses `steamwebhelper` and I have no idea why ). 

Anyway I have a workaround for now:
```
steam-run steam # :)
```
