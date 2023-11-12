From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ring-doorbell: 0.7.7 -> 0.8.0
Date: Sun, 12 Nov 2023 15:06:33 +0000
Message-ID: <266874.c1807153476@nixpkgs.nixlore.dev>
In-Reply-To: <266874@nixpkgs.nixlore.dev>
References: <266874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266874#issuecomment-1807153476
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi Graham, apologies I don’t understand how this repository works and what kind of things you’re merging/checking but to clarify:
> 
> * This _won’t_ be a breaking change for home assistant because there is a home assistant code change included in the library dependency bump to use the new exception types.
> * This will be a breaking change for other consumers who currently catch OAuthlib exceptions and will now have to capture ring_doorbell exceptions. Hence the release number increment is minor rather than patch.

Thanks for the info @sdb9696. This repo contains packages for Nix and NixOS, which some people use to manage Home Assistant installations declaratively (not an officially support Home Assistant installation mechanism, but it works well). It sounds like as long as we're up to date on Home Assistant itself (nixpkgs is on 2023.11.2), this should be ok. Thanks!
