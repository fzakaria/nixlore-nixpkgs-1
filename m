From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starsector: 0.96a-RC10 -> 0.97a-RC8
Date: Mon, 05 Feb 2024 23:18:04 +0000
Message-ID: <286586.c1928479086@nixpkgs.nixlore.dev>
In-Reply-To: <286586@nixpkgs.nixlore.dev>
References: <286586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286586#issuecomment-1928479086
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc. @necauqua . 

You were the one that added those extra JVM flags, on PR #181422, of which two caused a conflict with the default enabled GC. I remove those new GC flags in favour of the default one. However, do you agree with this? Are those flags, in general, superior to G1GC? Your opinion would be really appreciated!
