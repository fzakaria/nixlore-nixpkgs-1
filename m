From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: add declarative substituters option
Date: Wed, 10 Apr 2024 04:49:49 +0000
Message-ID: <294686.c2046534214@nixpkgs.nixlore.dev>
In-Reply-To: <294686@nixpkgs.nixlore.dev>
References: <294686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294686#issuecomment-2046534214
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, I was wondering why the ACL was growing like that. Please tag for backport to 23.11 :)

This is probably not feasible, as requiring users to set substituters via new NixOS options is pretty much a breaking change.
