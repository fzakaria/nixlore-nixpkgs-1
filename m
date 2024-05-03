From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/generic.nix: Fix CONFIG_RUST
Date: Fri, 03 May 2024 10:12:36 +0000
Message-ID: <308763.c2092707775@nixpkgs.nixlore.dev>
In-Reply-To: <308763@nixpkgs.nixlore.dev>
References: <308763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308763#issuecomment-2092707775
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm also wondering if we need to go back to optionalAttrs, since older kernels probably won't recognise CONFIG_RUST:

@OfBorg build linux_5_10
