From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build error caused by pyside 6.7.0
Date: Thu, 23 May 2024 12:45:02 +0000
Message-ID: <313786.rc1611629935@nixpkgs.nixlore.dev>
In-Reply-To: <313786.rc1610813103@nixpkgs.nixlore.dev>
References: <313786@nixpkgs.nixlore.dev> <313786.rc1610813103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313786#discussion_r1611629935
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch b/pkgs/development/tools/analysis/rizin/cutter-pyside-6.7.0.patch

I am currently trying to figure out if this is an issue in Pyside or Cutter. I created an issue for [Pyside](https://bugreports.qt.io/browse/PYSIDE-2764).
