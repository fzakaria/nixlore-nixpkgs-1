From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.asciicast: fix build
Date: Wed, 06 Mar 2024 05:40:44 +0000
Message-ID: <291604.c1980125137@nixpkgs.nixlore.dev>
In-Reply-To: <291604@nixpkgs.nixlore.dev>
References: <291604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291604#issuecomment-1980125137
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We went from `[pkgs.lzma.dev` to `with pkgs; [ lzma.dev`. Could it be that ofborg considered this a no-change, but in nix it actually is? I know it's not likely
