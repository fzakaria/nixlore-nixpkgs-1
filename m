From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] canarytail-client: add package to nixpkgs
Date: Wed, 16 Oct 2024 01:40:16 +0000
Message-ID: <345820.c2415552371@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820#issuecomment-2415552371
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right – but it’s concerning if an application that relies on cryptography isn’t being kept updated for new versions of Go’s cryptography libraries and is ignoring contributions to fix that. If your intention is to maintain the application as a fork yourself, then that could alleviate that concern, but we’d have a case of a Nixpkgs maintainer packaging their own application without there being any clear users other than yourself; usually I’d suggest offering a Nix package directly yourself in that case until it can be shown that there’s other people relying on the software.

My concern is that applications that are abandoned upstream often cause significant maintenance burden for Nixpkgs and end up broken anyway; the fact that this one already needs multiple patches to even get it working suggests that it’s not necessarily in a good state for us to accept as a new package.
