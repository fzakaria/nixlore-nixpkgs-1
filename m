From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensure: Init at 0.3.2
Date: Mon, 01 Jan 2024 14:07:16 +0000
Message-ID: <276339.r1799811586@nixpkgs.nixlore.dev>
In-Reply-To: <276339@nixpkgs.nixlore.dev>
References: <276339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276339#pullrequestreview-1799811586
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build fails on Darwin. There are two options:
1. If you know how to fix the build on Darwin, please fix it.
2. Simply add `platforms = platforms.linux` to the meta field to limit the build to Linux.
