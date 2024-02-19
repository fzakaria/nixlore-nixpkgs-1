From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 19 Feb 2024 16:26:57 +0000
Message-ID: <287077.c1952821382@nixpkgs.nixlore.dev>
In-Reply-To: <287077@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#issuecomment-1952821382
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @NickCao @LunNova @bjornfor Looks like there is a check within the cmake files for symlinks for a build platform of Darwin. All other builds seem to work. Can we mark that a buildPlatfrom build of Darwin will not work and get this merged? I don't have a Darwin system to trouble shoot this.
