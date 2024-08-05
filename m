From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/top-level/config.nix: nixfmt, declare options
Date: Mon, 05 Aug 2024 16:36:39 +0000
Message-ID: <330753.c2269476747@nixpkgs.nixlore.dev>
In-Reply-To: <330753@nixpkgs.nixlore.dev>
References: <330753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330753#issuecomment-2269476747
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically I didn't notice that the `config.foo or ...` constructions would no longer work, and it would either have to be replaced with a check on `options.foo.isDefined` or by explicitly setting the `default`

That's pretty hefty search-and-replace, and definitely a breaking change for external users. Setting the `default` is the least impactful option, as I see it, especially if there's a common and obvious default. Do you agree?
