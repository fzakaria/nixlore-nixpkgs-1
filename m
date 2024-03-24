From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] wolfssl: add patches for CVE-2024-0901 & CVE-2024-1545
Date: Sun, 24 Mar 2024 23:46:18 +0000
Message-ID: <298191.c2016993679@nixpkgs.nixlore.dev>
In-Reply-To: <298191@nixpkgs.nixlore.dev>
References: <298191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298191#issuecomment-2016993679
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's easy to avoid bumps on our stable branch, it's best to do so.

The lack of explicit breaking changes in the minor version bump is one thing, but there appear to be quite a few new features and "enhancements", each of which could introduce new unexpected bugs.
