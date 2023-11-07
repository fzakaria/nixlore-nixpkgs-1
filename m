From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_6.evdi
Date: Tue, 07 Nov 2023 13:32:35 +0000
Message-ID: <265868.c1798530233@nixpkgs.nixlore.dev>
In-Reply-To: <265868@nixpkgs.nixlore.dev>
References: <265868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265868#issuecomment-1798530233
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. Thanks for reporting this issue.
Indeed evdi does not support Linux >= v6.5 upstream, so I marked the evdi Kernel module broken with Linux 6.6: https://github.com/NixOS/nixpkgs/pull/266060
