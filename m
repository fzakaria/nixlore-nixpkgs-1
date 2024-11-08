From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Fri, 08 Nov 2024 14:26:19 +0000
Message-ID: <351151.c2464897524@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2464897524
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add the `uninitialized\n` thing to nixpkgs though

Would you mind explaining the intention of that? I don't understand how this helps in any of the reported issues in the PR.

As I understand, impermanence creates a bindmount for an already persisted `/etc/machine-id` triggering `systemd-machine-id-commit.service` That won't change.
