From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: freecad, medfile errors
Date: Thu, 15 Feb 2024 17:12:16 +0000
Message-ID: <287922.c1946630883@nixpkgs.nixlore.dev>
In-Reply-To: <287922@nixpkgs.nixlore.dev>
References: <287922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287922#issuecomment-1946630883
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I just figured out why I couldn't access it, apparently it was the nix-community binary cache that can't access it.. but why is that the case? And why would the community binary cache override the main nixos binary cache?
