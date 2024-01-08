From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.5.6 -> 2.6.2
Date: Mon, 08 Jan 2024 10:09:11 +0000
Message-ID: <273948.c1880704306@nixpkgs.nixlore.dev>
In-Reply-To: <273948@nixpkgs.nixlore.dev>
References: <273948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273948#issuecomment-1880704306
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we merge this to staging-next? qgis-ltr will be already broken there due to pdal being broken.

I am not aware of PDAL being broken. What do you mean by that ?

Current blockers for merging this PR are:

* QGIS-LTR can't build with PDAL 2.6.2
* We can't run PDAL unit tests with 2.6.2 (see: https://github.com/NixOS/nixpkgs/pull/275416)
