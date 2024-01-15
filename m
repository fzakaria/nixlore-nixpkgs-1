From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avidemux: make install path match rpath; fix runtime
Date: Mon, 15 Jan 2024 20:28:17 +0000
Message-ID: <281173.r1822223532@nixpkgs.nixlore.dev>
In-Reply-To: <281173@nixpkgs.nixlore.dev>
References: <281173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281173#pullrequestreview-1822223532
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Could we please also handle the double wrapping issue while at it? I think that we simply need a `dontWrapQtApps = true;`.
