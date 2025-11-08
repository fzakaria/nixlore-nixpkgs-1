From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ente-auth: init
Date: Sat, 08 Nov 2025 09:20:03 +0000
Message-ID: <421940.r3437891581@nixpkgs.nixlore.dev>
In-Reply-To: <421940@nixpkgs.nixlore.dev>
References: <421940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421940#pullrequestreview-3437891581
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this idea and I imagine it would save a few frustrating minutes for people on less mainstream DEs/WMs which don't have any keyrings enabled by default.

As a user I'm on dwm WM which focuses on minimalism, and I don't think it should set `services.gnome.gnome-keyring.enable` by default. However if I'm using `ente-auth`, I expect it to work without hunting down it's dependencies like `gnome-keyring` or any other keyring.

@niklaskorz in https://github.com/NixOS/nixpkgs/issues/459076#issuecomment-3496296599 your main argument against this was there are other keyrings, so ente-auth shouldn't specifically enable gnome-keyring. I think only enabling gnome-keyring if other keyrings and not present should solve that (see below). Are there any reasons only DEs/WMs should set this rather than ente-auth?
