From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.1-grpc-1.56.2
Date: Fri, 27 Sep 2024 13:24:50 +0000
Message-ID: <337110.c2379280627@nixpkgs.nixlore.dev>
In-Reply-To: <337110@nixpkgs.nixlore.dev>
References: <337110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337110#issuecomment-2379280627
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also an issue on x86-64 Darwin. The problem is in building gprc < 1.60 with clang >= 16. I think a patch to change the pinned version of rb-grpc would fix the problem?
