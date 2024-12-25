From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wol: fix build with GCC 14
Date: Wed, 25 Dec 2024 06:50:31 +0000
Message-ID: <368069.r2522372010@nixpkgs.nixlore.dev>
In-Reply-To: <368069@nixpkgs.nixlore.dev>
References: <368069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368069#pullrequestreview-2522372010
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.alpinelinux.org/alpine/aports/-/tree/master/testing/wol

looks like getline.m4 needs to include stdlib too
