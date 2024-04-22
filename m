From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motif: fix build with clang
Date: Mon, 22 Apr 2024 09:21:15 +0000
Message-ID: <302635.c2068906995@nixpkgs.nixlore.dev>
In-Reply-To: <302635@nixpkgs.nixlore.dev>
References: <302635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302635#issuecomment-2068906995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For aarch64-darwin it still fails for me with lots of
```
TextF.c:*: error: call to undeclared function...
```
