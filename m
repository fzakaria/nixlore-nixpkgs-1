From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: fix add halloy url scheme handler
Date: Thu, 28 Nov 2024 14:33:03 +0000
Message-ID: <351700.c2506260383@nixpkgs.nixlore.dev>
In-Reply-To: <351700@nixpkgs.nixlore.dev>
References: <351700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351700#issuecomment-2506260383
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is that documented? It's not listed here https://halloy.squidowl.org/url-schemes.html

Good catch! I have opened an [upstream PR](https://github.com/squidowl/halloy/pull/664) to add the corresponding documentation. It is used to share [the community themes](https://halloy.squidowl.org/configuration/themes/community.html) and is implemented [here](https://github.com/squidowl/halloy/blob/ac01ce15e54988f570361ae58ecc121c3bc71f55/data/src/url.rs#L73)! You can also find it in the [upstream desktop entry file](https://github.com/squidowl/halloy/blob/ac01ce15e54988f570361ae58ecc121c3bc71f55/assets/linux/org.squidowl.halloy.desktop#L10).
