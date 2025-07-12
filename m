From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add forceWayland flag
Date: Sat, 12 Jul 2025 14:11:36 +0000
Message-ID: <424521.c3065557425@nixpkgs.nixlore.dev>
In-Reply-To: <424521@nixpkgs.nixlore.dev>
References: <424521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424521#issuecomment-3065557425
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  (e.g. only work in Idea).

It seems that this flag also works on others jetbrains IDEs such a CLion, PyCharm, GoLand, Rust Rover, Android Studio etc

> In general I am against turning on features that are not already default upstream, especially in this case that it would result in inconsistent experience

From looking at the [youtrack issue](https://youtrack.jetbrains.com/issue/JBR-3206) and feature parity https://wiki.openjdk.org/display/wakefield/Work+breakdown it seems a good idea to be an opt-in

> If you want to add this as a flag for the derivation it is more ok-ish though.

i'm thinking about a `forceWayland`flag and adding the flags to extraWrapperArgs inside this attribute, would that be good enough?
