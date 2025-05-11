From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: add missing gtk3 gsettings-schemas
Date: Sun, 11 May 2025 08:36:16 +0000
Message-ID: <405950.c2869631667@nixpkgs.nixlore.dev>
In-Reply-To: <405950@nixpkgs.nixlore.dev>
References: <405950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405950#issuecomment-2869631667
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but if I disable that the problem still exists.

Found things like
https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fapplications%2Fnetworking%2Fbrowsers%2Fvivaldi%2Fdefault.nix#L220
And thought this was just missed at some point with qtcreator, because no one expects a qt app to depend on gtk3.
