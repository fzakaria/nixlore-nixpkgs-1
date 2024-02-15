From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.4.3 -> 1.4.5
Date: Thu, 15 Feb 2024 12:36:24 +0000
Message-ID: <289028.c1946015462@nixpkgs.nixlore.dev>
In-Reply-To: <289028@nixpkgs.nixlore.dev>
References: <289028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289028#issuecomment-1946015462
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to backport this to NixOS 23.11 to fix Nix working with S3 binary stores, but I'm not sure if such massive rebuild is OK for the release branch.
