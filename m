From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Wed, 26 Feb 2025 20:12:57 +0000
Message-ID: <377075.c2686090379@nixpkgs.nixlore.dev>
In-Reply-To: <377075@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#issuecomment-2686090379
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I finally got some time for this, thanks for your patience. Based on your code [I worked out a different implementation](https://github.com/sephii/nixpkgs/commit/da8d0818d28824529e23a9bead6e10d5144f8c3c) that does not rely on an assertion but on running the `adapt` command in the Caddyfile generation (inspired by the way it’s done in the nginx module).

I’ll let you check it out and make changes to your PR if you think it’s good, otherwise please let me know.
