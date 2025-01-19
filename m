From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.meminfo: unstable-2022-03-25 -> 1.1.1
Date: Sun, 19 Jan 2025 03:37:36 +0000
Message-ID: <374949.c2600579496@nixpkgs.nixlore.dev>
In-Reply-To: <374949@nixpkgs.nixlore.dev>
References: <374949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374949#issuecomment-2600579496
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft so the bot won't recreate it.

I'd suggest removing the updateScript or adding the ignore comment: 

https://github.com/NixOS/nixpkgs/blob/b98b2f8537bfb06354259831f1332fdcf5e7e173/pkgs/by-name/aw/aws-c-common/package.nix#L11
