From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Fri, 06 Sep 2024 17:16:24 +0000
Message-ID: <340125.c2334495250@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2334495250
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is highly unlikely that the updater could mess the files in `/nix/store`. The files inside the store are set to be immutable, so unless the updater remove this (that I find highly unlikely), the updater can't overwrite the files and will probably fail.
