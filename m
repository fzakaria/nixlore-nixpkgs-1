From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Etcher uses an EOL version of Electron
Date: Mon, 01 Jan 2024 13:38:24 +0000
Message-ID: <277911.c1873332154@nixpkgs.nixlore.dev>
In-Reply-To: <277911@nixpkgs.nixlore.dev>
References: <277911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277911#issuecomment-1873332154
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It uses electron 19: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/top-level/all-packages.nix#L8039
> 
> I'm assuming this is for compatibility reasons.

Just as some small feedback: Hiding the true dependency that way seems oddly confusing.
