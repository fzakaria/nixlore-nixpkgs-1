From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.SDL: fix build
Date: Sat, 14 Sep 2024 22:00:15 +0000
Message-ID: <310798.c2351172871@nixpkgs.nixlore.dev>
In-Reply-To: <310798@nixpkgs.nixlore.dev>
References: <310798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310798#issuecomment-2351172871
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any leads on SDL2? I tried the same `availableOn` plus a couple other things, but it still depends on some wayland stuff which doesn't play nice with musl.
