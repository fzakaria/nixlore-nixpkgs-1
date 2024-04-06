From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.3.2 -> 0.18.3.3
Date: Sat, 06 Apr 2024 19:12:14 +0000
Message-ID: <301678.c2041170368@nixpkgs.nixlore.dev>
In-Reply-To: <301678@nixpkgs.nixlore.dev>
References: <301678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301678#issuecomment-2041170368
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn’t notice that an upstream submodule was packaged separately and required version consistency. I added a PR for monero-cli: https://github.com/NixOS/nixpkgs/pull/302158

upstream only changed ci (Dockerfile) and `VERSION_REVISION` for cmake, If you are concerned about more impact requiring more testing, please revert this PR
