From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.postgrest on `aarch64-darwin`
Date: Mon, 21 Oct 2024 08:27:49 +0000
Message-ID: <347885.c2425970872@nixpkgs.nixlore.dev>
In-Reply-To: <347885@nixpkgs.nixlore.dev>
References: <347885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347885#issuecomment-2425970872
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think when https://github.com/PostgREST/postgrest/commit/c045b261c4f7d2c2514e858120950be6b3ddfba8 lands in release this should be fixed?

I checked that the above commit is not part of the latest release (`12.2.3`), but it is in the `devel` release tag. I am hoping it will land in the next release.
