From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Correct way to build useful and interactive OCI images
Date: Fri, 12 Apr 2024 14:37:48 +0000
Message-ID: <295681.c2051887017@nixpkgs.nixlore.dev>
In-Reply-To: <295681@nixpkgs.nixlore.dev>
References: <295681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295681#issuecomment-2051887017
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding `pkgs.coreutils` in `copyToRoot` ?
