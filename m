From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retrospy: fix icon resolution
Date: Mon, 13 May 2024 09:06:22 +0000
Message-ID: <311127.r2052096730@nixpkgs.nixlore.dev>
In-Reply-To: <311127@nixpkgs.nixlore.dev>
References: <311127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311127#pullrequestreview-2052096730
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few things to correctly support icons on linux.
1. Icons should not use a path as this breaks theming
2. Icons should be installed to the hicolor icon theme
3. I don't think ico files are supported by desktop files
