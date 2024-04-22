From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Mon, 22 Apr 2024 10:11:47 +0000
Message-ID: <302959.c2069008897@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2069008897
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  i'm wondering why choosing to package a development build instead of the stable branch (stable-1.5), but that's your choice of course

Thats a valid question.. I've opted to package the current development version due to these reasons:
- The last stable release [1.5.2](https://gitlab.com/etherlab.org/ethercat/-/tags/1.5.2) is really outdated. I was released 11 years ago.
- There were several packaging related changes in 1.6-devel regarding the building of documentation. I wanted to package it for the new changes rather the old to avoid redoing it once 1.6 becomes stable.
- I've seen quite some activity in the repo recently which gives me to believe that 1.6 could become stablized soon at which point I will bump the package in Nixpkgs.
