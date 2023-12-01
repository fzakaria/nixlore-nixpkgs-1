From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add openFirewall option
Date: Fri, 01 Dec 2023 16:56:37 +0000
Message-ID: <270467.r1760225514@nixpkgs.nixlore.dev>
In-Reply-To: <270467@nixpkgs.nixlore.dev>
References: <270467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270467#pullrequestreview-1760225514
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh wait, could you please also add `ip46tables -D` variants of those rules to `networking.firewall.extraStopCommands`?

Sorry and thanks!
