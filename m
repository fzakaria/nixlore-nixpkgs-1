From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 11:04:17 +0000
Message-ID: <397129.c2789292724@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2789292724
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, didn't notice this was already being worked on in #391811... @raboof should I close this? Also, someone was adding just temurin in #397042. That's probably a dup of your PR, too.

But `pkgs/development/compilers/zulu/24.nix` differ between my branch and your branch. I think the azul website mentions different versions for JDK FX builds compared to regular JDK. Could you look at that?
