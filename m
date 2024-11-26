From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: borgbackup-1.2.6 on x86_64-darwin
Date: Tue, 26 Nov 2024 15:01:09 +0000
Message-ID: <267536.c2501048532@nixpkgs.nixlore.dev>
In-Reply-To: <267536@nixpkgs.nixlore.dev>
References: <267536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267536#issuecomment-2501048532
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to build it again with the current master but it is still failing. I actually had to disable an additional test this time, `test_extract_xattrs_resourcefork`, since that one was failing as well.

not sure if it's an issue with my machine? no clue how to debug that honestly
