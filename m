From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Sun, 17 Dec 2023 23:48:00 +0000
Message-ID: <275092.c1859328225@nixpkgs.nixlore.dev>
In-Reply-To: <275092@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#issuecomment-1859328225
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275092 --extra-nixpkgs-config '{ cudaSupport = true; allowUnfree = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
