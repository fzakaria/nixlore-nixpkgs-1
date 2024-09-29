From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 07:44:49 +0000
Message-ID: <340707.c2381245523@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2381245523
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @sikmir for linking @autra's PR. Indeed what I missed with the `netcdf.override` was the usage of the unoverriden netcdf in the `cmakeFlags`. I incorporated your changes, but slightly differently, along with other improvements.

As for using `passthru.updateScript`, this won't be needed once we use `fetchFromGitHub`, as all automatic updating programs are capable of detecting new GitHub releases reliably.
