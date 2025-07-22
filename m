From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 2.2.8 -> 3.0.1
Date: Tue, 22 Jul 2025 21:57:55 +0000
Message-ID: <422276.c3104944261@nixpkgs.nixlore.dev>
In-Reply-To: <422276@nixpkgs.nixlore.dev>
References: <422276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422276#issuecomment-3104944261
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of a few months back there is better tooling for pnpm in nixpkgs. I've started packaging the vue-language-server differently to avoid the problems described above. 

My proposal here would be to merge this PR as a stop-gap solution for all the people wating on the vue-language-server v3 upgrade in nixpkgs. Meanwhile, i'll continue on the new packaging to get the automatic update working again.
