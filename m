From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gzdoom: add darwin support
Date: Fri, 14 Feb 2025 23:44:56 +0000
Message-ID: <382087.r2619072692@nixpkgs.nixlore.dev>
In-Reply-To: <382087@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087#pullrequestreview-2619072692
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this and welcome to nixpkgs!

Please make a separate commit for the changes made in `maintainer-list.nix` as such: `maintainers: add r4v3n6101`. There should also be a dedicated commit for adding you are a maintainer of both `gzdoom` and `zmusic`.

Also, be sure to properly squash your commits so only the relevant changes are kept.
