From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_asciidoctor-with-extensions_=E2=86=92_ascii?= =?utf-8?q?doctor-with-extensions?=
Date: Thu, 08 May 2025 16:01:44 +0000
Message-ID: <405193.c2863569114@nixpkgs.nixlore.dev>
In-Reply-To: <405193@nixpkgs.nixlore.dev>
References: <405193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405193#issuecomment-2863569114
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you are saying the following is not functioning?

https://github.com/NixOS/nixpkgs/blob/8edb045bd92ada0e6a3e92972c4b7808a362d3c6/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile#L3-L7

For example with the mathematical extension, are you using `-r` like they state in their README?

```
asciidoctor-pdf -r asciidoctor-mathematical
```

Ref: https://github.com/asciidoctor/asciidoctor-mathematical/blob/6316a270ec6e58a2735f626b089372c5c169aac7/README.md?plain=1#L23-L24
