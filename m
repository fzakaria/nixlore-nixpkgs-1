From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.36.1
Date: Tue, 08 Jul 2025 13:26:33 +0000
Message-ID: <423463.c3048969394@nixpkgs.nixlore.dev>
In-Reply-To: <423463@nixpkgs.nixlore.dev>
References: <423463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423463#issuecomment-3048969394
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updating the version string is not how you update a package.
Because you didn't update the hashes, it was trying to build using the old cached sources.

I already have an open PR, I'll try to get it merged soon:
https://github.com/NixOS/nixpkgs/pull/411185

I think you should close this PR and review mine so we can get it merged faster.
