From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam(?)
Date: Wed, 16 Oct 2024 00:24:52 +0000
Message-ID: <348369.c2415389033@nixpkgs.nixlore.dev>
In-Reply-To: <348369@nixpkgs.nixlore.dev>
References: <348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348369#issuecomment-2415389033
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by having `protontricks` in `programs.steam.extraPackages` but `programs.steam.protontricks.enable` works fine. If that's expected then close this
