From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Sun, 06 Oct 2024 08:54:51 +0000
Message-ID: <346792.c2395354870@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2395354870
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performing a `diff --recursive old/ new/` yields absolutely no output. Furthermore, running `find old/ -type f -exec bash -c 'cmp $0 new/${0#"old/"}' {} \;` also yields nothing.

It seems that despite the hash changing, the content is completely identical..
