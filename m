From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: CRAN and BioC update
Date: Sun, 05 Nov 2023 21:50:13 +0000
Message-ID: <263039.c1793855979@nixpkgs.nixlore.dev>
In-Reply-To: <263039@nixpkgs.nixlore.dev>
References: <263039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263039#issuecomment-1793855979
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hdf5` is broken, causing some of the builds in the `rPackages` tree to break. Otherwise looks fine, so I suggest we merge this, fix hdf5 in a different PR, and then work on bumping R to the latest release which came out last week.
