From: "s3igo" <s3igo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: add bash and fish shell completions
Date: Sat, 19 Apr 2025 08:57:20 +0000
Message-ID: <399954.c2816618004@nixpkgs.nixlore.dev>
In-Reply-To: <399954@nixpkgs.nixlore.dev>
References: <399954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399954#issuecomment-2816618004
X-GitHub-Login: s3igo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Nixpkgs manual has an example of using cross env when it's possible: https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded. Maybe use that?
> 
> Yes, this is precisely what I was looking for. When using this, there's no need to have a condition (`lib.optionalString`). If you could implement that preferred solution, it would be great.

As I'm still learning Nix, I'm confused about why this approach eliminates the need for `lib.optionalString`.
Could you please provide guidance on the implementation approach?
