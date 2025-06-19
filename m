From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perl540Packages.AppMusicChordPro
Date: Thu, 19 Jun 2025 14:45:41 +0000
Message-ID: <391371.c2988376227@nixpkgs.nixlore.dev>
In-Reply-To: <391371@nixpkgs.nixlore.dev>
References: <391371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391371#issuecomment-2988376227
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the failure comes from the perlPackages.Wx dependency. It seems that the build system is confused as to whether some files are C or C++? Unfortunately, I'm not sure how to fix that.

I'd say the relevant log portion of https://hydra.nixos.org/build/292155646/log begins at `Running Mkbootstrap for Wx ()`
