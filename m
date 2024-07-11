From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Python 3.12 packages segfault on import PyQt5
Date: Thu, 11 Jul 2024 15:53:44 +0000
Message-ID: <326333.c2223304195@nixpkgs.nixlore.dev>
In-Reply-To: <326333@nixpkgs.nixlore.dev>
References: <326333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326333#issuecomment-2223304195
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for the report! It is a general issue of Python 3.12 and PyQt5 I also encountered with other packages, for example:

https://github.com/moosepy/curvefitgui/issues/2

I wasn't sure whether to create a bug report regarding this, as this is usually avoidable, and also PyQt5 is deprecated for a long time. What does bother me, is that I don't know if the issue happens on other Linux distributions.

I'd advice to you to switch to PyQt6.
