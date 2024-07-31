From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 17:50:28 +0000
Message-ID: <330747.c2261049184@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261049184
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand you want to fix latest version, but if you are breaking previous isn't that good.

> ModuleNotFoundError: No module named 'pkg_resources'

This is likely `setuptools` missing.

The change you are proposing should work for all python versions. (And not for latest only.)

My concern is that by making the changes you are making, you may be breaking other versions. Goal is to make all versions work.
