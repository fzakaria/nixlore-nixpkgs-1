From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.hardhat: init
Date: Sat, 24 May 2025 11:30:06 +0000
Message-ID: <398498.c2906783601@nixpkgs.nixlore.dev>
In-Reply-To: <398498@nixpkgs.nixlore.dev>
References: <398498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398498#issuecomment-2906783601
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use `nodePackages`. We're not accepting new packages into it. Instead use `buildNpmPackage` or similar.
