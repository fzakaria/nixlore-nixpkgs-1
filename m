From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.14.1-unstable-2024-01-30 -> 1.14.4
Date: Thu, 11 Apr 2024 03:54:55 +0000
Message-ID: <299660.c2048884335@nixpkgs.nixlore.dev>
In-Reply-To: <299660@nixpkgs.nixlore.dev>
References: <299660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299660#issuecomment-2048884335
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this `env = prevAttrs.env // { NIX_CFLAGS_COMPILE = (prevAttrs.env.NIX_CFLAGS_COMPILE or "") + " -Wno-unused-parameter -Wno-sign-compare"; };` in my overlay/override to get it to build. Should this be included somehow or is everyone else just luckier getting the builds to work?
