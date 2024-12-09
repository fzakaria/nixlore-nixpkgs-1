From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svp: fix fhsenv version
Date: Mon, 09 Dec 2024 06:49:29 +0000
Message-ID: <363180.r2487891817@nixpkgs.nixlore.dev>
In-Reply-To: <363180@nixpkgs.nixlore.dev>
References: <363180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363180#pullrequestreview-2487891817
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, but this is not strictly necessary. I wrapped the FHS in another `stdenv.mkDerivation` call to properly set pname & version for the package.

With that said, since now FHS supports pname & version I might repackage some day to remove the extra layer of wrapping,

Reviewed-by: xddxdd <xddxdd@users.noreply.github.com>
