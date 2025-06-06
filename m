From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Fri, 06 Jun 2025 10:34:21 +0000
Message-ID: <410555.c2948830229@nixpkgs.nixlore.dev>
In-Reply-To: <410555@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2948830229
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Starting element desktop with `XDG_CURRENT_DESKTOP="GNOME"` explicitly set (I use Gnome Keyring) works.

I have had the same issue with vscode as well. The fix AFAIK is to explicitly pass the keyring provider as a command line arg to Electron. 

```
code --password-store=gnome-libsecret
```

@leona-ya could you try it and report back?
