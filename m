From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFlutterApplication: fix
Date: Sat, 28 Oct 2023 11:08:21 +0000
Message-ID: <263723.c1783780178@nixpkgs.nixlore.dev>
In-Reply-To: <263723@nixpkgs.nixlore.dev>
References: <263723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263723#issuecomment-1783780178
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you remove the depsListFile and vendorHash before your test?

Ah, of course - sorry! That explains how this got into `master`...
I've fixed the underlying problem here instead in #263939.
