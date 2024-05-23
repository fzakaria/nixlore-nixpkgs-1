From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build error caused by pyside 6.7.0
Date: Thu, 23 May 2024 18:59:36 +0000
Message-ID: <313786.c2127837849@nixpkgs.nixlore.dev>
In-Reply-To: <313786@nixpkgs.nixlore.dev>
References: <313786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313786#issuecomment-2127837849
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyside [fixed](https://code.qt.io/cgit/pyside/pyside-setup.git/commit/?id=4f9a20e3635f4f0957e0774588b1d9156e88a572) the issue. However, the change will probably land in 6.8.0. This patch can be reversed once 6.8.0 is released and Nixpkgs merges it. So there are currently two released version 6.7.0 and 6.7.1 which cause a compilation error with Cutter.
