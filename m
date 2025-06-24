From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: fix using sendmail
Date: Tue, 24 Jun 2025 09:47:38 +0000
Message-ID: <414965.c2999597070@nixpkgs.nixlore.dev>
In-Reply-To: <414965@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965#issuecomment-2999597070
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From OfBorg on aarch64:

> server # [  409.044053] systemd[1]: postgresql.service: Failed with result 'timeout'.

Looks like this timeout should be increased, but probably not related to this PR.
