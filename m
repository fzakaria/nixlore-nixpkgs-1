From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Tue, 08 Oct 2024 18:28:15 +0000
Message-ID: <336988.c2400545154@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2400545154
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe try comparing the sandbox parameters with each other and make changes. Your PR is missing some parameters.

Thank you, will do.

> I would also like to keep the enablePrivSep parameter in dhcpc

Yeah, removing it was not a good idea, I was already planning on bringing it back.
