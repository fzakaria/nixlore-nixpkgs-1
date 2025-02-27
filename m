From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Thu, 27 Feb 2025 06:59:53 +0000
Message-ID: <384229.c2687074967@nixpkgs.nixlore.dev>
In-Reply-To: <384229@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#issuecomment-2687074967
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, we now have at least golangci-lint, govulncheck and gopls for the list of latest packages. Maybe we should just add a goLatestBuildModule?

I'm not opposed to introducing a latest builder, but that won't solve the main issue of this PR which is specifying when we are bumping the default.
