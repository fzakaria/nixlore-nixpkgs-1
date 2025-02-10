From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rss-bridge: refactor, adopt, add package option as well as option to use `caddy` instead of `nginx`
Date: Mon, 10 Feb 2025 22:43:57 +0000
Message-ID: <356516.c2649424251@nixpkgs.nixlore.dev>
In-Reply-To: <356516@nixpkgs.nixlore.dev>
References: <356516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356516#issuecomment-2649424251
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@quantenzitrone I @Mynacol just pointed me to this MR. I did almost the same improvements in #379189 as you did. Sadly i did not discover this PR.

the formatting, removing `with lib;` and `webserver` implementation is much better in your MR. So I like to keep your changes.

adjustments I want to add:

- 6be8cb317296bb6b8fd4a21901cfa997285de47d
- 599d9cb7d2dc4ac07a7e4e333e2cafda7b4018b7

I took your changes and applied my commits+suggestions. Hope this is all fine to you.
