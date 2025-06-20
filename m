From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: package renamed on Linux
Date: Fri, 20 Jun 2025 14:13:58 +0000
Message-ID: <417883.c2991792662@nixpkgs.nixlore.dev>
In-Reply-To: <417883@nixpkgs.nixlore.dev>
References: <417883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417883#issuecomment-2991792662
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tagging me, as I wasn't aware that this issue existed at all... It was indeed intended as telegram usually gets run from the desktop file, so this rename would probably not affect anybody. My PR is only available in 25.11, as it wasn't backported. This could've been announced in [rl-2511.section.md](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md#backward-incompatibilities-sec-nixpkgs-release-2511-incompatibilities), but ultimately I don't think this is that much of a breaking change at all.

I do however see the following in [the previous release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2505.section.md):

> `ente-auth` now uses the name `enteauth` for its binary. The previous name was `ente_auth`.

Just for completeness, I'll just add it. Making a PR now.
