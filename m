From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Mon, 28 Oct 2024 15:28:38 +0000
Message-ID: <351151.c2441912586@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2441912586
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] a good approach would be to create `/etc/machine-id` when it does not exist and populate it with `uninitialized\n` as @arianvp suggests. To properly have the commit service work with the machine-id persisted under a non-standard prefix the service needs to be slightly adapted, otherwise it will fail - either silently or with an error. depending on the exact setup.

Is the `systemd-machine-id-commit.service` needed at all when doing that?
