From: "BenChand" <BenChand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tle: init at 1.4.0
Date: Fri, 07 Mar 2025 11:56:57 +0000
Message-ID: <387868.c2706268338@nixpkgs.nixlore.dev>
In-Reply-To: <387868@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868#issuecomment-2706268338
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> High-level question, but not blocking:
> 
> This extension allows installing more extensions non-declaratively...
> 
> ... is this really what we want in the context of nixpkgs? Somehow our goal is the exact opposite, right?

I'm not too sure what the best approach would be but I can outline my use-case - I'm working with a private postgres extension that is build outside of the nix ecosystem and is installed via pg_tle. I want to run integration tests through nix which requires spinning up a postgres instance during the build process, which requires the pg_tle extension to be present. If it's not suitable for nixpkgs I can close.
