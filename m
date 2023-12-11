From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [coq] metacoq library, update checksums for coq 8.17 and 8.18
Date: Mon, 11 Dec 2023 20:36:33 +0000
Message-ID: <273541.c1850849073@nixpkgs.nixlore.dev>
In-Reply-To: <273541@nixpkgs.nixlore.dev>
References: <273541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273541#issuecomment-1850849073
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes introduced in the default.nix by metacoq will no longer build coq 8.16 and below, because the build scripts were modified.
> 
> Now it builds 8.17 and 8.18 but not 8.16, 8.15, 8.14.
> 
> `default.nix` need to handle both old and new builds.

The updated patch builds all these on linux
