From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: remove FLATPAK option
Date: Tue, 31 Dec 2024 20:41:48 +0000
Message-ID: <360219.c2566702770@nixpkgs.nixlore.dev>
In-Reply-To: <360219@nixpkgs.nixlore.dev>
References: <360219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360219#issuecomment-2566702770
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > backporting [wxWidgets/wxWidgets#23633](https://github.com/wxWidgets/wxWidgets/pull/23633) is difficult,
> 
> Why is that the case? Will want to do that for #369710.

It was the case specifically for fixing orca-slicer. It would have involved many overrides, whereas removing the build-time option here was much easier.

In general, orca-slicer should probably become its own derivation and be completely independent of bambu-studio.
