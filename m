From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyarrow segmentation faults depening on import order
Date: Thu, 31 Oct 2024 19:55:27 +0000
Message-ID: <326230.c2450705133@nixpkgs.nixlore.dev>
In-Reply-To: <326230@nixpkgs.nixlore.dev>
References: <326230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326230#issuecomment-2450705133
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. See also: https://github.com/pytorch/pytorch/issues/124656
Looks like a polars/jemalloc bug
