From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 12:02:30 +0000
Message-ID: <408902.c2894152395@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894152395
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it's still completely inconsistent with what other *arr modules do and introduces more inconsistencies with the rest of nixos the further you go. Should we change all the other modules to use a DynamicUser?
> 
> 
> 
> That's the thing. It does not need to be consistent, it needs to fit the service and prowlarr (just like jackett) is nothing like the other *arr services.

Quite a lot of NixOS modules that are very similar to prowlarr have dataDir or stateDir options and don't rely on bind mounts. Tautulli, for example, is not really unlike prowlarr (at least, it's different from, say, lidarr in exactly the same way) and it supports this option. It also supports configuring the user and group. I don't think what I'm suggesting is remotely out of norm.
