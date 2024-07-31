From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 18:04:06 +0000
Message-ID: <330747.c2261077323@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261077323
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At master, without this PR, it builds:
* python310Packages.mlflow: https://termbin.com/o2x0
* python311Packages.mlflow: https://termbin.com/mz04

Current changes are breaking these versions.
