From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings commandLineArgs on an overlay for vscode breaks the ability to open files thru the cli with it
Date: Thu, 21 Nov 2024 18:48:06 +0000
Message-ID: <357956.c2492010695@nixpkgs.nixlore.dev>
In-Reply-To: <357956@nixpkgs.nixlore.dev>
References: <357956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357956#issuecomment-2492010695
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A good way to test this would be:

```shell
nix-shell -p vscode
code --disable-font-subpixel-positioning hello.txt
```
