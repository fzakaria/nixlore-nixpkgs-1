From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.leetcode-nvim: init at 2024-06-27
Date: Thu, 03 Oct 2024 09:28:33 +0000
Message-ID: <340378.c2390943955@nixpkgs.nixlore.dev>
In-Reply-To: <340378@nixpkgs.nixlore.dev>
References: <340378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340378#issuecomment-2390943955
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git cherry-pick b8581496dfb668d839e879c8e17393d44b726887 dc2ec23437620454af9f0beb4b96e5eb2a21d816 && nix-build -A vimPlugins.leetcode-nvim builds succesful, so... it is fixed by https://github.com/NixOS/nixpkgs/pull/342240
