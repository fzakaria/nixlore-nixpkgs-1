From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nbconflux: fix broken build by replacing versioned code
Date: Sun, 08 Sep 2024 23:23:53 +0000
Message-ID: <340615.c2336860151@nixpkgs.nixlore.dev>
In-Reply-To: <340615@nixpkgs.nixlore.dev>
References: <340615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340615#issuecomment-2336860151
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file you’re patching is a vendored copy of [Versioneer](https://github.com/python-versioneer/python-versioneer). I think we should simply de‐vendor it; 

Done and tested.
