From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [Backport release-24.05] nodejs recent updates
Date: Wed, 10 Jul 2024 15:32:10 +0000
Message-ID: <325550.c2220835698@nixpkgs.nixlore.dev>
In-Reply-To: <325550@nixpkgs.nixlore.dev>
References: <325550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325550#issuecomment-2220835698
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nodejs: run JS test suite as part of the checks

Well, this one turned out problematic, as seen in PR  #325844

Perhaps this backporting was choosing too much overall?
