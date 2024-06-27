From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Netbox_3.7.4_=E2=86=92_4.0?=
Date: Thu, 27 Jun 2024 08:46:30 +0000
Message-ID: <310219.c2194131741@nixpkgs.nixlore.dev>
In-Reply-To: <310219@nixpkgs.nixlore.dev>
References: <310219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310219#issuecomment-2194131741
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sooo, this is indeed going to be a big one. I've managed to get the NetBox test to be successful locally. Here's what needs to be done in nixpkgs:

- [x] #322896
- [x] #331288
- [x] #331750 that basically does what @KiruyaMomochi explained (thanks!)

In my local branch, I have also moved NetBox to `pkgs/by-name`, and removed the part of the patch that allowed configuring UNIX sockets for Redis, since it was upstreamed, so if you don't mind I'll open those ~~2~~ *n* PRs soon™.
