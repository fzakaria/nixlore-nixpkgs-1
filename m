From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] amp-cli: rewrite using writeShellApplication
Date: Mon, 07 Jul 2025 02:13:37 +0000
Message-ID: <422339.c3043283724@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339#issuecomment-3043283724
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A slower cadence, buildNpmPackage-based package

Unfortunately, not. Our internal APIs are constantly evolving, and having Nix users use an older one will result in pain for the Nixpkgs project and also for us in support.
