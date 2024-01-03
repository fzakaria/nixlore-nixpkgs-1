From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Wed, 03 Jan 2024 11:27:05 +0000
Message-ID: <277642.c1875219224@nixpkgs.nixlore.dev>
In-Reply-To: <277642@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#issuecomment-1875219224
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-tt` breaks the tests so I'm going to switch back to using `-t`, my last commit only fixes a `systemd-run` hang regression that was introduced by adding `-t`, I don't think it fixes #262686
