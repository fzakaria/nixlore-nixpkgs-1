From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:26:17 +0000
Message-ID: <296856.c2003318068@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003318068
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use mkYarnPackage. It is convoluted and should at some point be replaced by a hook which can be added to any stdenv.mkDerivation package, to allow for multi-language packages too.
