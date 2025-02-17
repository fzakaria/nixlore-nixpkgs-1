From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: update package set
Date: Mon, 17 Feb 2025 14:37:28 +0000
Message-ID: <382557.c2663314026@nixpkgs.nixlore.dev>
In-Reply-To: <382557@nixpkgs.nixlore.dev>
References: <382557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382557#issuecomment-2663314026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seemed to remove the “optional” dependencies of @vscode/vsce-sign, which are required for `vscode-extensions.rust-lang.rust-analyzer`
