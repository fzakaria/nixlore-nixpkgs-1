From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: don't build with grass by default
Date: Tue, 22 Oct 2024 07:44:48 +0000
Message-ID: <350203.c2428504438@nixpkgs.nixlore.dev>
In-Reply-To: <350203@nixpkgs.nixlore.dev>
References: <350203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350203#issuecomment-2428504438
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As already suggested in [#281189 (comment)](https://github.com/NixOS/nixpkgs/pull/281189#issuecomment-1893295901)
> 
> changing a default should be documented and also checked with `nixpkgs-review` for breakage.

There is no package depending on QGIS, nixpkgs-review is not necessary. But good point with documenting the change.
