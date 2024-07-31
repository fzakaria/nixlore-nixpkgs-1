From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 19:04:53 +0000
Message-ID: <330747.c2261212953@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261212953
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package is building, but the package is faulty, a test is missing. And such test has to be added to the package.
