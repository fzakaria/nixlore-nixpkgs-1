From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 14:12:02 +0000
Message-ID: <347450.rc1793606384@nixpkgs.nixlore.dev>
In-Reply-To: <347450.rc1793547939@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev> <347450.rc1793547939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#discussion_r1793606384
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/update.sh b/pkgs/by-name/os/osu-lazer/update.sh

Yep, I tested it by changing the version, some hashes, and some lines in deps.nix, then running the maintainer script.
