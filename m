From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] glibc: 2.38-27 -> 2.38-44
Date: Mon, 12 Feb 2024 10:57:25 +0000
Message-ID: <285329.c1938451811@nixpkgs.nixlore.dev>
In-Reply-To: <285329@nixpkgs.nixlore.dev>
References: <285329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285329#issuecomment-1938451811
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin It will hit 23.11 with this PR: https://github.com/NixOS/nixpkgs/pull/287448

In the mean time, a fix that covers the likely vulnerability is already in 23.11 (setting the setuid wrappers to limit the size of argv[0]).
