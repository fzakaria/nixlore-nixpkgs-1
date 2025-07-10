From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Thu, 10 Jul 2025 06:02:52 +0000
Message-ID: <417613.c3055716465@nixpkgs.nixlore.dev>
In-Reply-To: <417613@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#issuecomment-3055716465
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I guess we need to build xvfb with GLX support for this to work, which is now possible.

I am not familiar with xvfb,  swiching --disable-glx to --enable-glx does not yield a success build for xvfb. Waiting for your contribution.
And, what should i do before that, just simply disable the tests? Or use weston as a temporary solution.
