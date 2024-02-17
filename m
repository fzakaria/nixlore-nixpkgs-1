From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: add Metal support
Date: Sat, 17 Feb 2024 12:21:55 +0000
Message-ID: <286053.rc1493327055@nixpkgs.nixlore.dev>
In-Reply-To: <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
References: <286053@nixpkgs.nixlore.dev> <286053.patch.c174d176f001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286053#discussion_r1493327055
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix

RE: casing

The "opensubdiv:" in the PR title is sensitive because iirc Ofborg treats it as an attribute name and schedules some extra builds/tests if it's valid. The others it just makes sense to match to the nixpkgs attribute names for consistency, I guess
