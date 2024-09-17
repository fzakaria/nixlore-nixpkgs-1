From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Tue, 17 Sep 2024 02:44:10 +0000
Message-ID: <342294.c2354397095@nixpkgs.nixlore.dev>
In-Reply-To: <342294@nixpkgs.nixlore.dev>
References: <342294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342294#issuecomment-2354397095
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the old version broken on kernels older than 6.1?

Maybe not, perhaps the old version will build for kernels <= 6.1

But since kernel upgrades (even major ones) are backported I am inclined to backport this.
