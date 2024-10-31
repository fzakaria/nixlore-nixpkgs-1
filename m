From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an oci container image with babashka results in > 600 megabyte image
Date: Thu, 31 Oct 2024 17:19:34 +0000
Message-ID: <352635.c2450418581@nixpkgs.nixlore.dev>
In-Reply-To: <352635@nixpkgs.nixlore.dev>
References: <352635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352635#issuecomment-2450418581
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow. `babashka-unwrapped` produces a tarball of 46M, compared to `babashka` which produces 624M.

What is the difference? I thought the wrapped version just provided readline functionality?
