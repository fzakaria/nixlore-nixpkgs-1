From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.7.0-unstable-2024-05-09 -> 1.9.2
Date: Fri, 21 Jun 2024 03:38:55 +0000
Message-ID: <321055.c2181942449@nixpkgs.nixlore.dev>
In-Reply-To: <321055@nixpkgs.nixlore.dev>
References: <321055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321055#issuecomment-2181942449
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it [fails multi installer test](https://github.com/NixOS/nixpkgs/pull/321055/checks?check_run_id=26488767354), @tmuehlbacher would there be a upstream commit fixing this soon?

I remember Kent said this is harmless, ie. won't eat your data. But since this test fails, I am hesitant to merge this as this might cause other issues.

@onny would love if you could test this with encrypted root!
