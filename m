From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `dockerTools.buildImageWithNixDb` reproducible
Date: Thu, 29 Feb 2024 09:39:47 +0000
Message-ID: <289840.c1970757887@nixpkgs.nixlore.dev>
In-Reply-To: <289840@nixpkgs.nixlore.dev>
References: <289840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289840#issuecomment-1970757887
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to dust off an old laptop and run the tests there (i.e. running `nix-build -A nixosTests.docker-tools` succeeded). Is there something else I need to do, or do I just wait for someone to merge this?
