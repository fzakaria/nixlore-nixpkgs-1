From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-utils on aarch64-apple-darwin
Date: Wed, 14 Feb 2024 15:11:43 +0000
Message-ID: <288468.c1944031825@nixpkgs.nixlore.dev>
In-Reply-To: <288468@nixpkgs.nixlore.dev>
References: <288468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288468#issuecomment-1944031825
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that [_aws-vault_ relies on _xdg-utils_](https://github.com/NixOS/nixpkgs/blob/f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8/pkgs/tools/admin/aws-vault/default.nix#L25), and fails to build in this same way.
