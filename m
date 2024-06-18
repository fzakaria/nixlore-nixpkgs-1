From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rioxarray: disable failing tests on aarch64-linux
Date: Tue, 18 Jun 2024 08:41:33 +0000
Message-ID: <320524.c2175540077@nixpkgs.nixlore.dev>
In-Reply-To: <320524@nixpkgs.nixlore.dev>
References: <320524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320524#issuecomment-2175540077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does upstream handle this? I assume the tests are there for a reason. Is the tested property actually irrelevant for the packages depending on this library?

It is quite often that we find ourselves disabling flaky tests in nixpkgs. I am pretty confident that the package is working fine on ARM linux.


> If not as high precision is needed as the failing tests check for, maybe they can be loosened by lifting the limits rather than completely disabling them?

I reported the issue upstream. They might relax the tolerance on those tests.
