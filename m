From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: disable telemetry by default
Date: Fri, 14 Feb 2025 09:38:21 +0000
Message-ID: <381817.c2658749089@nixpkgs.nixlore.dev>
In-Reply-To: <381817@nixpkgs.nixlore.dev>
References: <381817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381817#issuecomment-2658749089
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @GaetanLepage why was this merged without my consent? I'm the maintainer of the package and this doesn't allow the users to allow telemetry data to be processed, which is the only way we can improve the generation.

Sorry @domenkozar. This was indeed a mistake on my part. I thought that the change made sense for the nixpkgs repo. The correct thing would have been to wait for your approval.
Feel free to revert this commit.
