From: "Phr0stByte" <Phr0stByte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge-gui: patch source to support Qt 6.8
Date: Tue, 03 Dec 2024 02:33:51 +0000
Message-ID: <350283.c2513415264@nixpkgs.nixlore.dev>
In-Reply-To: <350283@nixpkgs.nixlore.dev>
References: <350283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350283#issuecomment-2513415264
X-GitHub-Login: Phr0stByte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > All of this is very confusing - is there a nixos 24.11 fix? If so, can we just get the fixed one in the 24.11 channels so we can simply just run an update?
> 
> The backport was merged into the `release-24.11` branch yesterday #360778
> 
> It's not yet reached the `nixos-24.11` branch as of writing (according to https://nixpk.gs/pr-tracker.html?pr=360778)

Thanks. Using the flatpak which is working for now, until the fix makes the main nixos channels
