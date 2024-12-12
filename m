From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Thu, 12 Dec 2024 14:50:24 +0000
Message-ID: <361191.c2539168270@nixpkgs.nixlore.dev>
In-Reply-To: <361191@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#issuecomment-2539168270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For most modules, NixOS users only need to activate the corresponding `enable` option and can expect a reasonable and working default configuration.

That is not really true. For example many webservices require you to set a domain and sometimes even outright refuse to evaluate if that is not given.

> Users that want to use avahi and have concerns can still review the default configuration - as they would do on any other distribution.

The default configuration shouldn't be like: you are almost certainly required to turn this off, to have a good and reasonable experience just because upstream has this or that default. We don't need to copy the bad parts of other distros where you first need to change all the defaults because they suck and are known to be bad defaults.
