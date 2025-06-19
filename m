From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 19 Jun 2025 11:44:55 +0000
Message-ID: <418136.c2987780199@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#issuecomment-2987780199
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but does want to have SSH host keys configured for some other reason (e.g. they're used for host identification in some other way)

What exactly would be the reason for doing so? I'm reluctant to add another option without a very good justification on why it is needed. If it's a very niche use case this can still be done via some extra systemd service instead.
