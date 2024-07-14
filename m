From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Sun, 14 Jul 2024 14:50:36 +0000
Message-ID: <325673.c2227375694@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2227375694
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as far as I can tell, I'm unable to reproduce the issue with Open-WebUI 0.3.8

Given that `self.decode()` appears in the error stack, I suggest you attempt to reproduce it using some unicode-related queries.  I still don't know the exact cause of the error, but I did use Chinese charactors in my query
