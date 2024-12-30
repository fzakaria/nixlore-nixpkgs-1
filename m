From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.3.0 -> 18.4.0
Date: Mon, 30 Dec 2024 19:56:48 +0000
Message-ID: <368682.c2565865017@nixpkgs.nixlore.dev>
In-Reply-To: <368682@nixpkgs.nixlore.dev>
References: <368682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368682#issuecomment-2565865017
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens are you sure? it's `cargoHash` specifically I'm talking about, not the `fetchFromGitHub` one

https://github.com/NixOS/nixpkgs/blob/4ebcf75588254667fce06b1bc31fb3940c9c15e3/pkgs/by-name/at/atuin/package.nix#L23-L27

in my [fork](https://github.com/poopsicles/nixpkgs/blob/atuin/18.4.0/pkgs/by-name/at/atuin/package.nix#L23), the macOS bit is empty, but it builds on my machine because (I assume) it's NixOS

afaik, it's because of #308089 and I mean, I'm sure using `cargoLock` instead would mitigate that, but it's 134KB and #327064 is an issue
