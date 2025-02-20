From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Crystal programming language
Date: Thu, 20 Feb 2025 21:20:49 +0000
Message-ID: <380143.c2672710092@nixpkgs.nixlore.dev>
In-Reply-To: <380143@nixpkgs.nixlore.dev>
References: <380143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380143#issuecomment-2672710092
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't package a lot of Crystal programs in nixpkgs (less than 20) and I think it'd be okay to only ship the latest version of Crystal now that 1.x has been out for 4 years.

This would reduce the burden for contributors and simplify the package options for end users on [`search.nixos.org`](https://search.nixos.org/packages?channel=24.11&query=crystal).
