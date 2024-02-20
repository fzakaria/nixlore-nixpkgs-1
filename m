From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] mlflow: 2.7.0 -> 2.12.1
Date: Tue, 20 Feb 2024 19:02:23 +0000
Message-ID: <289835.c1954877500@nixpkgs.nixlore.dev>
In-Reply-To: <289835@nixpkgs.nixlore.dev>
References: <289835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289835#issuecomment-1954877500
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah OK I did not see https://huntr.com/repos/mlflow/mlflow and they do not mention all the security issues in their release notes...

I might take a look to see if we can only backport the sec fixes but it will likely have to wait this week end.

If the bump to 2.10.2 is considered safe enough to be backported the PR should be rewritten to cherry-pack the patches from `master`, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
