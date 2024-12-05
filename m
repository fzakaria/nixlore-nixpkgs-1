From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] vtk: switch to new sdk pattern on darwin
Date: Thu, 05 Dec 2024 20:16:01 +0000
Message-ID: <359457.c2521307966@nixpkgs.nixlore.dev>
In-Reply-To: <359457@nixpkgs.nixlore.dev>
References: <359457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359457#issuecomment-2521307966
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures for `python311Packages.sfepy` and `python312Packages.sfepy` seem to be introduced here. The others are the same on the target branch.
