From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awkward-cpp: 46 -> 47
Date: Fri, 11 Jul 2025 20:35:53 +0000
Message-ID: <422523.c3063746135@nixpkgs.nixlore.dev>
In-Reply-To: <422523@nixpkgs.nixlore.dev>
References: <422523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422523#issuecomment-3063746135
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, for `buildPythonPackages` the `meta.platforms` is set by some default. I'm not aware of any additional limitations that we need to impose on awkward-cpp.
