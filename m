From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Tue, 27 Aug 2024 21:24:42 +0000
Message-ID: <336609.c2313606290@nixpkgs.nixlore.dev>
In-Reply-To: <336609@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#issuecomment-2313606290
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated all dependencies of the `pam_rssh` package to allow building with Rust 1.80 and opened a pull request in the upstream repository: https://github.com/z4yx/pam_rssh/pull/21

The package source can be reverted back to the upstream repository after it has been merged.
