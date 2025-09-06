From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Sat, 06 Sep 2025 10:38:10 +0000
Message-ID: <421201.r3192132515@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#pullrequestreview-3192132515
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> If you need to enable or disable optional functionality of a dependency, add an explicit flag to the package and use override instead.

In my view, this is the most important guidance. There will obviously be cases where there is a need to customize things. Pointing out that it can be done with `override` and (usually) a very minor change to the package paints a wide path that will work out for almost every case I know about.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
