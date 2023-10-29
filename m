From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.somafm: init at 2.0.1
Date: Sun, 29 Oct 2023 15:24:22 +0000
Message-ID: <264179.c1784143022@nixpkgs.nixlore.dev>
In-Reply-To: <264179@nixpkgs.nixlore.dev>
References: <264179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264179#issuecomment-1784143022
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Through the cpython [std library](https://docs.python.org/3/library/xml.html?highlight=xml#module-xml):

```
❯ nix-shell -p python3 -I nixpkgs=. --run python
Python 3.11.5 (main, Aug 24 2023, 12:23:19) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import xml.etree.ElementTree as ET
>>>
```
