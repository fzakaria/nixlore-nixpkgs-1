From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia.withPackages` fails to build environment
Date: Sat, 30 Dec 2023 23:39:29 +0000
Message-ID: <277410.c1872626877@nixpkgs.nixlore.dev>
In-Reply-To: <277410@nixpkgs.nixlore.dev>
References: <277410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277410#issuecomment-1872626877
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I forgot about the workaround. Disabling pre-compilation works indeed.
