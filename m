From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] openstack-config: remove hardcoded default password for the root account
Date: Fri, 16 Aug 2024 21:51:10 +0000
Message-ID: <335179.r2243601938@nixpkgs.nixlore.dev>
In-Reply-To: <335179@nixpkgs.nixlore.dev>
References: <335179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335179#pullrequestreview-2243601938
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.openstack-image-metadata` looks good, I have also confirmed the build with some personal images (but I was not too worried with the removal of a NixOS option).

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
