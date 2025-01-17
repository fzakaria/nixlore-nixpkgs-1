From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: fix cross builds
Date: Fri, 17 Jan 2025 09:48:50 +0000
Message-ID: <371477.r2558413507@nixpkgs.nixlore.dev>
In-Reply-To: <371477@nixpkgs.nixlore.dev>
References: <371477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371477#pullrequestreview-2558413507
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to understand how `buildPackages` works. I came across `pkgs/stdenv/cross/default.nix` but I still don't get where it's getting the `jdk` property from. Any pointer?
