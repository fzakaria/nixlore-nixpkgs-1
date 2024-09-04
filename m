From: "lumpsoid" <lumpsoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Wed, 04 Sep 2024 08:47:48 +0000
Message-ID: <289936.c2328277175@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2328277175
X-GitHub-Login: lumpsoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initial commit after which the error started is `github:NixOS/nixpkgs/c1ce56e9c606b4cd31f0950768911b1171b8db51` when the 3.24 version update was made on 2024-08-28

I don't think this is any important information, but it confused me that the day before (2024-08-27) most commits were with version 3.22 and only on [this commit](https://github.com/NixOS/nixpkgs/commit/bf4565a7fcd267f714d0377ed506a9a3ebc67f58) `github:NixOS/nixpkgs/bf4565a7fcd267f714d0377ed506a9a3ebc67f58` which only adds some checks about including unit tests, flutter was on version 3.24, but that might be something I don't understand how nix works
