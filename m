From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Fri, 10 Oct 2025 17:42:08 +0000
Message-ID: <384207.c3391475122@nixpkgs.nixlore.dev>
In-Reply-To: <384207@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#issuecomment-3391475122
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does shellcheck really complain about `[` vs `[[` ?

I think `shellcheck --severity=style` does, as `[[` is considered safer.
