From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 13:36:08 +0000
Message-ID: <266262.c1805736609@nixpkgs.nixlore.dev>
In-Reply-To: <266262@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#issuecomment-1805736609
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overall LGTM, still missing a fix for #249727 though.

I only got that error with the previous version (`1.8.2`) which seemed to be broken. I don't know what the issue was, but upgrading to `2.0.0` seems to fix it. At least I haven't encountered it since.
