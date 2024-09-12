From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httptoolkit{,-server}: init at 1.19.0
Date: Thu, 12 Sep 2024 14:51:23 +0000
Message-ID: <322432.c2346522313@nixpkgs.nixlore.dev>
In-Reply-To: <322432@nixpkgs.nixlore.dev>
References: <322432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322432#issuecomment-2346522313
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I finally managed to figure out how to not have to use the prebuilt `node-datachannel` binaries. (I figured out how to do `cmake-js` based packaging while packaging the `kando` package)
