From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: fix build
Date: Thu, 31 Oct 2024 11:55:44 +0000
Message-ID: <352340.c2449673091@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340#issuecomment-2449673091
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zi3m5f distutils was moved to setuptools from python312.

https://docs.python.org/zh-cn/3.10/library/distutils.html

Some submodule of distutils are moved to other place and distutils itself was moved to setuptools._distutils
