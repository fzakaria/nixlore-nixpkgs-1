From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Wed, 02 Apr 2025 19:04:12 +0000
Message-ID: <377075.c2773453472@nixpkgs.nixlore.dev>
In-Reply-To: <377075@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#issuecomment-2773453472
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there was #380894 already dealing with this stuff ...

This PR was created on Jan 26, your PR was created on Feb 10.

Your PR seems to suffer from the same problem that was mentioned in this discussion regarding the use of environment variables in the Caddy config. We should either disable the configuration check at build time by default, or find a way to only enable it if we’re sure the config can be checked locally.
