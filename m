From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] nixos/duplicity: Add support for --include-filelist / --exclude-filelist
Date: Mon, 15 Jul 2024 14:38:52 +0000
Message-ID: <327386.r2177907433@nixpkgs.nixlore.dev>
In-Reply-To: <327386@nixpkgs.nixlore.dev>
References: <327386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327386#pullrequestreview-2177907433
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Using `--{in,ex}clude-filelist` was broken on `nixos-24.05`. This backport restores this functionality. It's 100% backwards compatible and won't affect any existing uses of `duplicity`.

cc @fpletz

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
