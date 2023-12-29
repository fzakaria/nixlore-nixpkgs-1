From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunodo-cli: init at 0.10.3
Date: Fri, 29 Dec 2023 18:22:03 +0000
Message-ID: <275674.c1872260830@nixpkgs.nixlore.dev>
In-Reply-To: <275674@nixpkgs.nixlore.dev>
References: <275674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275674#issuecomment-1872260830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean buildNpmPackage which is different from buildNodePackage and has nothing to do with nodePackages or mkYarnPackage.

If a simple npm install works, then buildNpmPackage should work without patches.
