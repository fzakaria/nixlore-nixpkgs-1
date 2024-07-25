From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Thu, 25 Jul 2024 21:40:56 +0000
Message-ID: <301634.c2251443947@nixpkgs.nixlore.dev>
In-Reply-To: <301634@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#issuecomment-2251443947
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, from researching a similar issue (lots of warnings being printed about that flag) I think that hook could be removed entirely.

https://github.com/NixOS/nixpkgs/pull/330015
