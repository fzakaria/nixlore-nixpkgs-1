From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Wed, 04 Dec 2024 17:52:16 +0000
Message-ID: <338177.rc1870024282@nixpkgs.nixlore.dev>
In-Reply-To: <338177@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1870024282
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -77,6 +77,8 @@
>  
>  - [Quickwit](https://quickwit.io), sub-second search & analytics engine on cloud storage. Available as [services.quickwit](options.html#opt-services.quickwit).
>  
> +- [QuakeJS](http://www.quakejs.com), port of ioquake3 to JavaScript. Available as [services.quakejs](options.html#opt-services.quakejs).

Should go in 25.05 unless we want to backport this.
