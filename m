From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioMinimal: 3.10.11.0 -> 3.10.12.0
Date: Thu, 20 Feb 2025 10:42:35 +0000
Message-ID: <383611.c2671116746@nixpkgs.nixlore.dev>
In-Reply-To: <383611@nixpkgs.nixlore.dev>
References: <383611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383611#issuecomment-2671116746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building it now locally. Note the removal of `boost = boost186` in `all-packages.nix` - I removed it since I noticed a warning about multiple versions of a certain boost shared objects that may conflict.
