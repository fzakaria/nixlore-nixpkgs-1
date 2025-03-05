From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Wed, 05 Mar 2025 22:43:57 +0000
Message-ID: <350097.c2702246528@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2702246528
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this PR is a non-starter. It would be dramatically unexpected behavior for NixOS to differ from pretty much every other distro w.r.t. this. I don't agree with @SuperSandro2000's *reasoning* for closing this PR, but I have to say I'm sad to see it reopened nonetheless. As I stated in my [December 8th comment](https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2526526155), this is unprecedented. I think this change should be abandoned.
