From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Wed, 01 Oct 2025 19:53:11 +0000
Message-ID: <402179.c3357908533@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3357908533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few lines above those optional dependencies are always provided https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/yt/yt-dlp/package.nix#L45

I do not use that feature and have not planned to really support it due to time constraints but what you tried to provide the dependencies likely does not work on NixOS.
