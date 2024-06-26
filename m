From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pythonPackages.cffi on x86_64-darwin
Date: Wed, 26 Jun 2024 08:18:45 +0000
Message-ID: <322191.c2191099608@nixpkgs.nixlore.dev>
In-Reply-To: <322191@nixpkgs.nixlore.dev>
References: <322191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322191#issuecomment-2191099608
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just noticed: These are the two tests fixed by https://github.com/NixOS/nixpkgs/commit/0b499eb86239cae23e52ba7c8ad2c3d30e6ed5b8

So I guess somehow this patch isn't applied here even though it should be. I will investigate.
