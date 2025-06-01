From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2022-08-08 -> 2025-03-20 (+ by-name move and maintainer update)
Date: Sun, 01 Jun 2025 11:44:57 +0000
Message-ID: <389211.c2927095910@nixpkgs.nixlore.dev>
In-Reply-To: <389211@nixpkgs.nixlore.dev>
References: <389211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389211#issuecomment-2927095910
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does cptofs work though? Even if not a channel blocker anymore, I wouldn't like breaking cptofs.

It worked on everything that I tried, this included manual invocations with various filesystem types and file sizes, as well as building some of the release artifacts that make use of `cptofs` (`proxmoxImage`, `amazonImage`, etc.).
