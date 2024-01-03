From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Etcher uses an EOL version of Electron
Date: Wed, 03 Jan 2024 05:09:18 +0000
Message-ID: <277911.c1874854826@nixpkgs.nixlore.dev>
In-Reply-To: <277911@nixpkgs.nixlore.dev>
References: <277911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277911#issuecomment-1874854826
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It uses electron 19: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/top-level/all-packages.nix#L8039
> > I'm assuming this is for compatibility reasons.
> 
> Just as some small feedback: Hiding the true dependency that way seems oddly confusing.

The `.override` scheme is the one [currently enforced in nixpkgs](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults). I don't like putting `electron_19` in `all-packages.nix` either, but there's nothing I can do about it.

The Etcher upgrade is currently being tracked in #261626.
