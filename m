From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Thu, 11 Jul 2024 20:44:15 +0000
Message-ID: <326365.c2223909182@nixpkgs.nixlore.dev>
In-Reply-To: <326365@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#issuecomment-2223909182
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo that would make much more sense (even if I'm not a maintainer of Rust support for nixpkgs). Also, make sure to target staging rather than master because changes like this require a lot of rebuilds.
