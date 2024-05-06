From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: refactor runpath resolution
Date: Mon, 06 May 2024 11:11:12 +0000
Message-ID: <309518.c2095765938@nixpkgs.nixlore.dev>
In-Reply-To: <309518@nixpkgs.nixlore.dev>
References: <309518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309518#issuecomment-2095765938
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that it's likely to have unwanted side-effects. My current solution is to manually override OBS to set decklinkSupport to true (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/obs-studio/default.nix#L51 for implementation details), but i agree that it might be nicer for something like that to be set automatically when you turn on the module.
