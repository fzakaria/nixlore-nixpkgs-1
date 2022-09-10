From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Sat, 10 Sep 2022 11:43:05 +0000
Message-ID: <295044.c1988794939@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988794939
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module style composition would be nice.
It allows the `mkDerivation` logic (huge) to be split up into module, allow certain bits to be reused between simple packages and RFC-92 packages and improve a number of small annoyances like https://github.com/NixOS/nixpkgs/issues/190577

The module system we have is a bit too complicated and possibly a little slow for the purpose of packaging. A module system with only the features we need would be simpler; for example: https://gist.github.com/roberth/940dff88ca5f5f95949dc309dbe60a65
