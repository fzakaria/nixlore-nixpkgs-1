From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:28:45 +0000
Message-ID: <270727.c1832653238@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1832653238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly relevant info, because you're working on switch-to-configuration, is the following issue.

Currently the responsibilities of the script are a little ambiguous, and changing it is prone to break deployment tools that aren't `nixos-rebuild`, including `nixos-rebuild` of the previous generation. I'm proposing to document the responsibilities here, and provide a new script that has a more complete behavior.
- https://github.com/NixOS/nixpkgs/issues/266290

(just fyi, no action needed here)
