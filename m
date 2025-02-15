From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-cloudwatch-agent: condense module options
Date: Sat, 15 Feb 2025 23:02:02 +0000
Message-ID: <379716.c2661139233@nixpkgs.nixlore.dev>
In-Reply-To: <379716@nixpkgs.nixlore.dev>
References: <379716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379716#issuecomment-2661139233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the title change is breaking the OfBorg checks since it's trying to instantiate `nixos/amazon-cloudwatch-agent` instead of `amazon-cloudwatch-agent`?

Hmm weird. NixOS modules related PRs should be named `nixos/<module_name>: ...`.
https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
