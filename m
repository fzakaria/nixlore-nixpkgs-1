From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 2.7.3 -> 2.10.5
Date: Wed, 07 Jan 2026 13:57:05 +0000
Message-ID: <396544.c3719014670@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544#issuecomment-3719014670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I split things into multiple commits a bit - first trying to fix dependencies before the update, then updating. I was not able to fix the build of apache-airflow itself *before* the update, but at least the dependency chain was building at that stage. After the update, apache-airflow is now building as well - at least on x86_64-linux. I did not test any functionality - and I don't intend to either. This package is currently entirely broken, so making it build is an improvement over that status quo.

Any further improvement will be done in / after #434461, when updating the package to the very latest version.
