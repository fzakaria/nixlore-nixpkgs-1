From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Mon, 07 Apr 2025 11:09:41 +0000
Message-ID: <359533.c2782953100@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2782953100
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix the wraping/patching code of nixpkgs' Zoom package to work with the [newest release](https://github.com/NixOS/nixpkgs/pull/393649), but failed.  As a workaround I wrapped Zoom in a `buildFHSEnv`, as suggested in comments here (not to fix the issue at hand, but just to get it working again in general).  This wrapping allowed me to trivially add those `xdg-desktop-portal` packages to Zoom's environment.

I have never used `xdg-desktop-portal`, so I can't tell if it's working, but you might want to test my solution.  Please see https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2782940887 for details.
