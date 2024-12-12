From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: use `types.attrsWith` for `settings`
Date: Thu, 12 Dec 2024 09:49:30 +0000
Message-ID: <363939.r2498672752@nixpkgs.nixlore.dev>
In-Reply-To: <363939@nixpkgs.nixlore.dev>
References: <363939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363939#pullrequestreview-2498672752
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm very much in favor of giving those attributes proper names in the docs, but I'm not sure about the first one being called "rule-name". Since the corresponding manpage [`tmpfiles.d(5)`](https://www.freedesktop.org/software/systemd/man/tmpfiles.d) does not mention "rule", I imagine this may cause some confusion for first time users of the module. I'd suggest naming it something like "config-name" or "package-name".

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
