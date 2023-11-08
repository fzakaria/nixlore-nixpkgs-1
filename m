From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.geoalchemy2: 0.14.1 -> 0.14.2
Date: Wed, 08 Nov 2023 21:21:56 +0000
Message-ID: <266114.c1802699663@nixpkgs.nixlore.dev>
In-Reply-To: <266114@nixpkgs.nixlore.dev>
References: <266114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266114#issuecomment-1802699663
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please change the commit message and the PR title to `python311Packages` from `pythonPackages`? `pythonPackages` means the packages for `Python2`.

I'm pretty sure changing this file updates geoalchemy2 for any python\*Packages, so imho pythonPackages was the most neutral choice. Would you be fine with python\*Packages ?

Edit: Okay it doesn't doesn't support python 2, so maybe python3Packages?
