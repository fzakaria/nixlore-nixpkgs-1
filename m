From: "JackPala" <JackPala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Sat, 17 May 2025 13:31:45 +0000
Message-ID: <401907.c2888396630@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-2888396630
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisrnj Yeah it is an issue with the libaries called in the package and is likely fixed in: 

https://github.com/NixOS/nixpkgs/pull/378184

That being said my Nix ability does not extend to manual implementation of the nix changes to this package, and it has been stuck in a phase of requiring 4 reviewers for atleast a few weeks now.

If you have a method to implement that change correctly into your NixOS config, by all means post it here so we can have a solution until the reviewers review that package change.

 If I figure it out I will do the same. I'll check now and see if I can figure it out.
