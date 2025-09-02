From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Tue, 02 Sep 2025 20:53:32 +0000
Message-ID: <404663.c3246759567@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3246759567
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If possible, we should vendor the blobs ourselves

@hustlerone What is the best way to go about doing this? Should I just use a `pkgs.fetchurl` to get the binaries from the same place as the original repo (I.e. the links in https://github.com/Mexit/MultiOS-USB/tree/master/binaries)? Or should I try to find the equivalent definitions in nixpkgs? Seems like either approach would be somewhat brittle.
