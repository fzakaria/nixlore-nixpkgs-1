From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12Packages.python-on-whales fails pydantic dependency check
Date: Sat, 02 Nov 2024 05:39:46 +0000
Message-ID: <353040.c2452878354@nixpkgs.nixlore.dev>
In-Reply-To: <353040@nixpkgs.nixlore.dev>
References: <353040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353040#issuecomment-2452878354
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you trying to build dbx? A fix similar to https://github.com/NixOS/nixpkgs/commit/1d1b7c6f37317 needs to be applied to that package.
