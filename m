From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sat, 22 Mar 2025 12:09:01 +0000
Message-ID: <392018.r2708015110@nixpkgs.nixlore.dev>
In-Reply-To: <392018@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#pullrequestreview-2708015110
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to see this PR merged. Just a few comments from me though.

I see a few uses of `builtins` but ideally we should use `lib` for those as they may improve backwards compatibility with older nix versions.
