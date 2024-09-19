From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Thu, 19 Sep 2024 02:12:12 +0000
Message-ID: <342670.c2359838025@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2359838025
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may try to extend this to build the nuget dependencies based on the packages.lock.json, a specified nuget.config file (or default to the built-in dotnet sources), and providing multiple urls to fetchurl/fetchzip. This way, one could have dependencies from alternative sources like is already handled by the existing deps script. The benifit to this approach would be easier packaging where the upstream is locking their packages, or after they start locking them. I'll be spending more time on it where I can.
