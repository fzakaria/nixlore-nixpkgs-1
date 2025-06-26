From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rsudoas
Date: Thu, 26 Jun 2025 11:49:57 +0000
Message-ID: <420074.c3008211140@nixpkgs.nixlore.dev>
In-Reply-To: <420074@nixpkgs.nixlore.dev>
References: <420074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420074#issuecomment-3008211140
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintenance in nixpkgs aside, this still is a bad idea.

> Applications in the Unix authentication stack such as PAM/D-Bus modules or SUID binaries should be considered carefully, and should have a maintained and responsible upstream.

See [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md).

This is not acceptable for nixpkgs.

Sidenote: We removed the package request template for good reason. You are welcome to contribute, but i'd personally appreciate some more careful consideration for maintainability and security aspects.
