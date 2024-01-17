From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Wed, 17 Jan 2024 20:19:31 +0000
Message-ID: <281213.c1896627660@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1896627660
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test the PR it works all fine (also ran `nixpkgs-review`, on this PR, but I still would like to know why are needed : 
- msrestazure
- and azure-mgmt-nspkg

I believe removing both do not break the build process/nor self-test.
