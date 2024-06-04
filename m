From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: build correctly with clang (on FreeBSD)
Date: Tue, 04 Jun 2024 18:38:47 +0000
Message-ID: <317214.c2148172258@nixpkgs.nixlore.dev>
In-Reply-To: <317214@nixpkgs.nixlore.dev>
References: <317214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317214#issuecomment-2148172258
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious how this worked on Darwin without this patch, seeing as this seems to trigger a mass rebuild. Does the darwin stdenv contain some hack to alias gcc to clang?
