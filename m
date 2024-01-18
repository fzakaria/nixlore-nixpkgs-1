From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Thu, 18 Jan 2024 11:19:14 +0000
Message-ID: <281213.c1898287479@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1898287479
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested building @katexochen ? You have not run into this error with `msrestazure` [#281213 (comment)](https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1897064404) ?
> 
> Will do thorough check by tonight/review, hopefully we'll merge tonight as well, so master gets the fix.

Yes, builds fine locally and seems to also build in CI. The error you posted seems to be about `python3.11-azure-mgmt-kusto` which wasn't touched in this PR.
