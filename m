From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookletimposer: remove + maintainer email address update
Date: Tue, 02 Jan 2024 09:27:46 +0000
Message-ID: <278100.c1873783191@nixpkgs.nixlore.dev>
In-Reply-To: <278100@nixpkgs.nixlore.dev>
References: <278100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278100#issuecomment-1873783191
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the maintainer thing, the name -> github name correspondance can be seen in [/maintainers/maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L536). It's a bit confusing I'll admit.

This also made me notice that this email address was outdated, I've added a commit to fix that if that's ok for you.
