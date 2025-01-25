From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.google-chrome: support aarch64-linux
Date: Sat, 25 Jan 2025 20:17:32 +0000
Message-ID: <376786.r2574081011@nixpkgs.nixlore.dev>
In-Reply-To: <376786@nixpkgs.nixlore.dev>
References: <376786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376786#pullrequestreview-2574081011
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR just changes `meta.platforms` to allow building on aarch64-linux, but the package won't work at all as it fetches the x64 debian package. 

I am not sure if Google even releases builds for aarch64.
