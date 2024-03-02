From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki,nixos/wordpress,nixos/invoiceplane: Remove deprecated isCoercibleToString
Date: Sat, 02 Mar 2024 21:25:24 +0000
Message-ID: <292801.r1912744246@nixpkgs.nixlore.dev>
In-Reply-To: <292801@nixpkgs.nixlore.dev>
References: <292801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292801#pullrequestreview-1912744246
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should be `isConvertibleWithToString`, not `isStringLike`. See https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L971-L973
