From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Fri, 07 Jun 2024 14:39:51 +0000
Message-ID: <291040.c2154985650@nixpkgs.nixlore.dev>
In-Reply-To: <291040@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#issuecomment-2154985650
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been using this locally

This is what I've been doing as well, and it works well so far, no problems.

> worked around this by just disabling tests for these

I did not have to disable any tests. I'm not sure what your setup is, but I added `github:squarepear/nixpkgs/gdtoolkit-4` as an input to my nixos config inputs (I'm using flakes), added it as an overlay to my channels, and then included gdtoolkit_4 in my system packages. Didn't have to do anything else like disabling tests.
