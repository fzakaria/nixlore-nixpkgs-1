From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] top-level: use callPackages where inheriting packages
Date: Tue, 19 Mar 2024 10:16:13 +0000
Message-ID: <297051.c2006688317@nixpkgs.nixlore.dev>
In-Reply-To: <297051@nixpkgs.nixlore.dev>
References: <297051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297051#issuecomment-2006688317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you check if the internals of those packages are similar to unstable? If a package got refactored in the meantime, this could cause regressions and the initial PR had some oversights already.
