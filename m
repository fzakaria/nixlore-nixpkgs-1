From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: remove much-loosened-up server_url check
Date: Fri, 17 Jan 2025 20:12:35 +0000
Message-ID: <374374.c2599117159@nixpkgs.nixlore.dev>
In-Reply-To: <374374@nixpkgs.nixlore.dev>
References: <374374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374374#issuecomment-2599117159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would have been nice to ping me, since I originally added the assertion.

> The new, much looser check, is not practical to be implemented in Nix

I think it wouldn't be hard at all. Should I try to? I remember it being very frustrated when headscale stopped working due to this check and I couldn't reach my server anymore but I guess the check has been in place long enough that nobody uses an unsupported configuration anymore.
