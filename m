From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_texlive_2024-20241027_=E2=86=92_2024-final?=
Date: Sun, 09 Mar 2025 13:06:19 +0000
Message-ID: <388423.c2708847334@nixpkgs.nixlore.dev>
In-Reply-To: <388423@nixpkgs.nixlore.dev>
References: <388423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388423#issuecomment-2708847334
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a very worrying error when compiling LuaTeX on Darwin:
```
ld: malformed 64-bit a.b.c.d.e version number: 4.81742
```
because 81742 > 1023.

I am sure there is a simple fix for this but I don't know what it is.
