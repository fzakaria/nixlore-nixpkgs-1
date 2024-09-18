From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce `mesonBuildDir`
Date: Wed, 18 Sep 2024 19:46:33 +0000
Message-ID: <335818.c2359276609@nixpkgs.nixlore.dev>
In-Reply-To: <335818@nixpkgs.nixlore.dev>
References: <335818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335818#issuecomment-2359276609
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jonringer/nixpkgs/blob/master/pkgs/development/tools/build-managers/meson/setup-hook.sh#L23-L24 this is the hard-coded `build` in the Meson setup hook that needs to be modified.
