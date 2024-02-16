From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.4.3 -> 1.4.5
Date: Fri, 16 Feb 2024 14:54:53 +0000
Message-ID: <289028.c1948531342@nixpkgs.nixlore.dev>
In-Reply-To: <289028@nixpkgs.nixlore.dev>
References: <289028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289028#issuecomment-1948531342
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great to backport this to NixOS 23.11 to fix Nix working with S3 binary stores, but I'm not sure if such massive rebuild is OK for the release branch.

There is `staging-23.11` for these situations.
