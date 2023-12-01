From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: 29.1.3 -> 30.0.0
Date: Fri, 01 Dec 2023 18:24:47 +0000
Message-ID: <269008.c1836579950@nixpkgs.nixlore.dev>
In-Reply-To: <269008@nixpkgs.nixlore.dev>
References: <269008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269008#issuecomment-1836579950
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have intel gpu it would be great to test if onevpl works okay.

Other than that, I would like to get details about what to do with onevpl and qrcodegencpp. 
OneVPL probably should be made package in nixpkgs but as I don't own intel gpu I don't really have a way to test it, just made it to get obs to build without disabling QSV.
qrcodegencpp not sure if it should be output of qrcodegen or another package.

Obs  works fine for me  with current changes.
