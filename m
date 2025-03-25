From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Tue, 25 Mar 2025 21:52:37 +0000
Message-ID: <393108.c2752631396@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2752631396
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have split up my commits in order to document the changes better. 

1. The `c++filt` removal actually fixes a build failure that is present on master, but wasn't hit by hydra, as it's in the already cached FOD.
2. The bump itself. To avoid build failures during bisections, I obviously included the build-system change in the version bump
3. I removed the cross build fix that seems to be unnecessary now
