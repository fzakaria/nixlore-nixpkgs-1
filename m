From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: allows overriding the default defconfig file
Date: Mon, 10 Feb 2025 16:25:15 +0000
Message-ID: <380281.c2648583063@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281#issuecomment-2648583063
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it does trigger rebuild, but the defconfigFile seems to be ignored? Maybe I'm doing something wrong, check my previous edited message for the details

maybe you can set `ignoreConfigErrors = false;` and see what might conflict.
