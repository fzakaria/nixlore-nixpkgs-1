From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:28:28 +0000
Message-ID: <296856.c2003322076@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003322076
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git grep 'yarn.*yarn-offline-mirror'` reveals how many packages are already rolling their own thing, and not using the over-complicated mkYarnPackage. Ideally, all these would be de-duplicated once we add a hook.
