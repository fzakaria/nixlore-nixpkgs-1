From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qgis build is failing during sip-build
Date: Mon, 15 Jan 2024 17:03:14 +0000
Message-ID: <281100.c1892525225@nixpkgs.nixlore.dev>
In-Reply-To: <281100@nixpkgs.nixlore.dev>
References: <281100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281100#issuecomment-1892525225
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sip 6.8.0` is causing this build failure (see: https://github.com/qgis/QGIS/issues/55481). `sip` version was bumped in https://github.com/NixOS/nixpkgs/pull/271586 .
