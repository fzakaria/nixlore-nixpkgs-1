From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: add declarative substituters option
Date: Sat, 13 Apr 2024 16:53:33 +0000
Message-ID: <294686.c2053700320@nixpkgs.nixlore.dev>
In-Reply-To: <294686@nixpkgs.nixlore.dev>
References: <294686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294686#issuecomment-2053700320
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably not feasible, as requiring users to set substituters via new NixOS options is pretty much a breaking change.

True. Since the file is generated even if the substituters option is not set by the user, I have to agree.
