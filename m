From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: orca-slicer
Date: Tue, 19 Mar 2024 22:37:22 +0000
Message-ID: <297167.c2008279261@nixpkgs.nixlore.dev>
In-Reply-To: <297167@nixpkgs.nixlore.dev>
References: <297167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297167#issuecomment-2008279261
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When reporting build failures it's very helpful if you provide which revision of nixpkgs you are running on. 

I assume you are using an older revision, as AFAICT this was fixed in https://github.com/NixOS/nixpkgs/pull/296839
Have you tried the current `nixos-unstable` branch?
