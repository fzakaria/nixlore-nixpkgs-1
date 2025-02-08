From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.polars: 1.12.0 -> 1.21.0
Date: Sat, 08 Feb 2025 12:30:26 +0000
Message-ID: <380049.c2645358601@nixpkgs.nixlore.dev>
In-Reply-To: <380049@nixpkgs.nixlore.dev>
References: <380049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380049#issuecomment-2645358601
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im guessing the failures are due to strict version changes or something entirely other than polars, there are no breaking changes between 1.12 and 1.21

The test suite fails because of the s3 stuff
