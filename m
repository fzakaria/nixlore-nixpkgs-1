From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Wed, 01 Jan 2025 20:36:10 +0000
Message-ID: <369631.c2567138603@nixpkgs.nixlore.dev>
In-Reply-To: <369631@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#issuecomment-2567138603
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the egregious memory use when cross building: I commented out all attributes of stdenv.mkDerivation except name and version and got the same issue, so the memory issue does not come from the computation you replaced by genericClosure.
