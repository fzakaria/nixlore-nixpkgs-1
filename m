From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound module: set correct `networking.networkmanager.dns` value
Date: Wed, 13 Mar 2024 08:41:29 +0000
Message-ID: <295541.c1993830523@nixpkgs.nixlore.dev>
In-Reply-To: <295541@nixpkgs.nixlore.dev>
References: <295541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295541#issuecomment-1993830523
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed that the unbound module sets the `networking.networkmanager.dns` option, I'll drop that in another pr.
As to the question you asked about being able to use unbound with networkmanager, I'm afraid you cant because upstream doesn't support that anymore and if you want support regarding this ask in the freedesktop community spaces.
