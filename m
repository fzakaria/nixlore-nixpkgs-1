From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: Add erlang_27 as runtime dependency
Date: Sat, 26 Oct 2024 17:24:07 +0000
Message-ID: <351458.r2397308706@nixpkgs.nixlore.dev>
In-Reply-To: <351458@nixpkgs.nixlore.dev>
References: <351458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351458#pullrequestreview-2397308706
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please undo the formatting, this shouldn't be included in standard PRs. 

The package should take `erlang` as an attribute and if a different version than default is needed it should be set in all-packages. See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
