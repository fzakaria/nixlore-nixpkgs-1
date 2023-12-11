From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.8.21 -> 1.8.22
Date: Mon, 11 Dec 2023 00:03:19 +0000
Message-ID: <272804.c1849135777@nixpkgs.nixlore.dev>
In-Reply-To: <272804@nixpkgs.nixlore.dev>
References: <272804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272804#issuecomment-1849135777
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Peder Bergebakken Sundt ***@***.***> writes:

> The nixpkgs-review seems to pass, but when it tries to load me into the review shell i get the following error:
> So for some reason, the nixpkgs-review shell tries to source this non-executable text file...

I can enter review shell successfully without any issues. My
nixpkgs-review version is 2.10.3.

By the way, your issue may be caused by nixpkgs-review instead of this
pr itself.
