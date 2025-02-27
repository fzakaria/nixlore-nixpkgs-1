From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages in nativeBuildInputs uses wrong architecture when cross-compiling
Date: Thu, 27 Feb 2025 19:10:14 +0000
Message-ID: <305858.c2688867481@nixpkgs.nixlore.dev>
In-Reply-To: <305858@nixpkgs.nixlore.dev>
References: <305858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305858#issuecomment-2688867481
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `buildPackages.python3.withPackages` as a workaround for this.
