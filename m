From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.jenkins-job-builder
Date: Fri, 06 Dec 2024 12:30:17 +0000
Message-ID: <362054.c2523116434@nixpkgs.nixlore.dev>
In-Reply-To: <362054@nixpkgs.nixlore.dev>
References: <362054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362054#issuecomment-2523116434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openstackdocstheme 3.4.0 added python 3.12 support but we forgot to update the disabled line in https://github.com/NixOS/nixpkgs/commit/55131d78ae2b5ac07e4721455f5eaed9f6349c65 . Also I think pbr "fixed" python 3.12 support in the meantime.
