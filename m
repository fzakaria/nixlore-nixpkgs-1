From: "lemoer" <lemoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: TexText fail to detect GUI library
Date: Tue, 07 Apr 2026 13:59:48 +0000
Message-ID: <384042.c4199526099@nixpkgs.nixlore.dev>
In-Reply-To: <384042@nixpkgs.nixlore.dev>
References: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042#issuecomment-4199526099
X-GitHub-Login: lemoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in unstable:

```
[TexText][INFO    ]: Checking if GTK is available...
[TexText][WARNING ]:    ...GTK3 is not found (but TkInter maybe available as a fall back...).
[TexText][INFO    ]:       GTK3 offers the best user experience. You may refer to the installation
[TexText][INFO    ]:       instructions to make it available:
[TexText][INFO    ]:       https://textext.github.io/textext/install/linux.html
[TexText][INFO    ]: Checking if Tk interface (tkinter) is available...
[TexText][WARNING ]:    ...tkinter is not found (but maybe GTK3 is available).
[TexText][ERROR   ]: Neither GTK nor TkInter has been found! Without such a GUI framework TexText
[TexText][ERROR   ]: will not work. Refer to the messages above for any details.
...
[TexText][ERROR   ]: TexText requirements are not met. Please follow instructions https://textext.github.io/textext/
```
