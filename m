From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsflash: 3.1.6 -> 3.2.0
Date: Wed, 27 Mar 2024 12:54:44 +0000
Message-ID: <299291.c2022699787@nixpkgs.nixlore.dev>
In-Reply-To: <299291@nixpkgs.nixlore.dev>
References: <299291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299291#issuecomment-2022699787
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it looks like it's caused by this change to require glib 2.80 which we don't have in nixpkgs yet:

https://gitlab.com/news-flash/news_flash_gtk/-/commit/77fb3033de4c4b9ff38a0749f04feb4b6071db46#1b290eb385892bfd4870c08a785598e98c8691b7_22_20
