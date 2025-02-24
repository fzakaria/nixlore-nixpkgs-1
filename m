From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Mon, 24 Feb 2025 14:12:48 +0000
Message-ID: <384229.c2678535476@nixpkgs.nixlore.dev>
In-Reply-To: <384229@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#issuecomment-2678535476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, we now have at least golangci-lint, govulncheck and gopls for the list of latest packages. Maybe we should just add a goLatestBuildModule?
