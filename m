From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2023.3.1 -> 2023.3.2
Date: Sat, 30 Dec 2023 13:47:46 +0000
Message-ID: <277573.c1872531433@nixpkgs.nixlore.dev>
In-Reply-To: <277573@nixpkgs.nixlore.dev>
References: <277573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277573#issuecomment-1872531433
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like https://github.com/NixOS/nixpkgs/pull/273957 this only updates the binaries. Source builds are marked as 2023.3.2, but are actually still 2023.2.2. See https://github.com/NixOS/nixpkgs/pull/275418 and [this readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/readme.md).
