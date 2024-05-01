From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Wed, 01 May 2024 21:18:07 +0000
Message-ID: <291484.rc1586841527@nixpkgs.nixlore.dev>
In-Reply-To: <291484.rc1586840028@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev> <291484.rc1586840028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#discussion_r1586841527
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix

Please replace the deprecated `--replace` calls with `--replace-fail` -- you'll find that multiple of them are not doing anything at all and should be removed. You can compare with my final version at https://github.com/n8henrie/nixpkgs/blob/5e07a2f2a33c273b0da38e1d812080fbb5ac6ec6/pkgs/applications/office/espanso/default.nix#L110
