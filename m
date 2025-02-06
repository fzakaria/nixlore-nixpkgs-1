From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.2.1 -> 4.3.0.6
Date: Thu, 06 Feb 2025 08:09:59 +0000
Message-ID: <369699.c2639109588@nixpkgs.nixlore.dev>
In-Reply-To: <369699@nixpkgs.nixlore.dev>
References: <369699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369699#issuecomment-2639109588
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, due to an update of `selenium` this now fails on `x86_64-linux` due to an upstream bug in `selenium` (https://github.com/SeleniumHQ/selenium/pull/14823)  which I submitted a fix in https://github.com/NixOS/nixpkgs/pull/379545 yesterday
Sadly, this is targeted against `staging` and I forgot to mark this PR as `draft` in the meantime. Until `selenium` is fixed, this should probably be reverted
