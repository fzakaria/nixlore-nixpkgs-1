From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: corefonts on macOS
Date: Sat, 04 Nov 2023 12:50:53 +0000
Message-ID: <265444.c1793434846@nixpkgs.nixlore.dev>
In-Reply-To: <265444@nixpkgs.nixlore.dev>
References: <265444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265444#issuecomment-1793434846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try mv'ing the file first to another name like?

```
# MacOS and their stupid case insensitive file system...
mv arial.ttf arial.ttf.other
mv arial.ttf.other Arial.ttf
```
