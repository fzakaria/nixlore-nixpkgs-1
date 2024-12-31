From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: introduce rootUser and rootPasswordFile options
Date: Tue, 31 Dec 2024 09:18:19 +0000
Message-ID: <369507.c2566273456@nixpkgs.nixlore.dev>
In-Reply-To: <369507@nixpkgs.nixlore.dev>
References: <369507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369507#issuecomment-2566273456
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this looks reasonable as it seems there is no better way to pass the credentials to Minio.

We should also add an entry to the release notes as this is a breaking change for existing minio users.
