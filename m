From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Wed, 28 Aug 2024 15:38:32 +0000
Message-ID: <328472.rc1734913069@nixpkgs.nixlore.dev>
In-Reply-To: <328472.rc1698396153@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.rc1698396153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1734913069
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix

I think the lib functions are making good progress, but feel free to put a version of the functions you need in local `let` bindings with a reference to the PR URLs so that they don't need the level of scrutiny that we apply to `lib` changes.
