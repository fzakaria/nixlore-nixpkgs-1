From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 05 Dec 2023 10:57:40 +0000
Message-ID: <272177.c1840514033@nixpkgs.nixlore.dev>
In-Reply-To: <272177@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#issuecomment-1840514033
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm marking this as draft: Not because I don't think it's ready for review but because I think we need to have a discussion around the implications it has to remove python test running from the critical path in nixpkgs.

I think if we introduce such a convention, and then update our `release*` sets so Hydra pick these up that we're good to go.
