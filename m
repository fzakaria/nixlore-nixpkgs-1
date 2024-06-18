From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Tue, 18 Jun 2024 14:16:31 +0000
Message-ID: <318036.c2176218041@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2176218041
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the same issue, as `idea-community = if stdenv.isDarwin || stdenv.isAarch64 then idea-community-bin else idea-community-src` (assuming you're on x86_64-linux).

@herberteuler do you want to add the additional jdk_17 and default src to it? (you can suggest a better idea or we could wait for 2024.2, but i don't know when that is released).
