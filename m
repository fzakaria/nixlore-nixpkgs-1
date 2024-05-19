From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Sun, 19 May 2024 19:06:02 +0000
Message-ID: <299830.r2065129796@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#pullrequestreview-2065129796
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM, going for merge.
#### :white_check_mark: build

Result of `nixpkgs-review pr 299830` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- wivrn

#### checklist
- [X] server runs w/o nixos module (just avahi cfg)
- [X] server runs w nixos module
- [ ] needs testing w android client

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
