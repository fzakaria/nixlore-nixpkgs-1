From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql-workbench
Date: Mon, 15 Jan 2024 13:50:07 +0000
Message-ID: <281112.c1892213740@nixpkgs.nixlore.dev>
In-Reply-To: <281112@nixpkgs.nixlore.dev>
References: <281112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281112#issuecomment-1892213740
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke in this PR merge https://github.com/NixOS/nixpkgs/pull/275620
Okay, the problem's with libxml2, which changed its interface a bit
