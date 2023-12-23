From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Sat, 23 Dec 2023 04:47:35 +0000
Message-ID: <275614.c1868204955@nixpkgs.nixlore.dev>
In-Reply-To: <275614@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#issuecomment-1868204955
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice there's a [v12.0.2](https://github.com/PostgREST/postgrest/releases/tag/v12.0.2) now. I made a PR https://github.com/SFrijters/nixpkgs/pull/3 to update. It builds but I haven't tested it apart from running `./result/bin/postgrest --help`.
