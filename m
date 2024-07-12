From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Fri, 12 Jul 2024 17:10:36 +0000
Message-ID: <320900.c2225990051@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2225990051
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have more exact steps? For example, this (in an empty dir) seems to work for me:
> 
> `nix shell ~/.cache/nixpkgs-review/pr-326588/nixpkgs#swiftPackages.swift -c bash -c 'swift package init && swift build'`
> 
> I can also run `swiftc Sources/*/*.swift` in the generated project.
> 
> I only have access to the darwin community builder, so that's what I'm testing on.

I'm genuinely so confused, errors are disappearing and appearing 😭. I'm going to try building it off your PR, see if it works.
