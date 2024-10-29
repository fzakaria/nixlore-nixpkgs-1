From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Tue, 29 Oct 2024 10:19:24 +0000
Message-ID: <341219.c2443810443@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2443810443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> factorio is now crashing on steam for me after updating my flake, can anyone test if its because of this?

I got it working before running natively by adding libdecor to systemPackages. I talked to the devs about this and it is somewhere loaded from inside SDL and has pretty bad error handling.

Also Try using the pre-release Steam Linux Runtime. I am not sure if the fixes for loading drivers is still in beta or got releases by now.
