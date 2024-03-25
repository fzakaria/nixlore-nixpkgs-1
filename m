From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.9.2 -> 16.10.1
Date: Mon, 25 Mar 2024 23:25:44 +0000
Message-ID: <298726.c2019097684@nixpkgs.nixlore.dev>
In-Reply-To: <298726@nixpkgs.nixlore.dev>
References: <298726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298726#issuecomment-2019097684
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workhorse binary was renamed, so we either need something like https://github.com/NixOS/nixpkgs/commit/8fed2d57c4671c59624f968d3f32e0405d8f2585 or rename it back, in the package.

Also the assets build can be simplified like so https://github.com/NixOS/nixpkgs/commit/40275f85e67d8e3d551c525d5d3b8db59139cccf#diff-11b03a0bb59415ef7b95aabd63ee29430eb5f3a496feb1e39f19b823f23b4fcc. idk what exactly the up- and downsides of this change are, besides "fewer lines in the buildPhase".
