From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dvc-objects: 3.0.3 -> 3.0.6
Date: Thu, 11 Jan 2024 20:18:24 +0000
Message-ID: <279989.c1887900752@nixpkgs.nixlore.dev>
In-Reply-To: <279989@nixpkgs.nixlore.dev>
References: <279989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279989#issuecomment-1887900752
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dependency on shortuuid is dropped, and funcy is conditional on python version.

There are still some left-overs which requires `shortuuid` for the tests.
