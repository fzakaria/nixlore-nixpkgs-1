From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Fri, 30 Aug 2024 22:12:32 +0000
Message-ID: <338485.c2322436482@nixpkgs.nixlore.dev>
In-Reply-To: <338485@nixpkgs.nixlore.dev>
References: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485#issuecomment-2322436482
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix does not permit setcap, so that's not possible.
What is possible is, if you use NixOS, use `security.wrappers` options accordingly.
This could potentially be done in the main module but I'd want reviewers/maintainers to look into the security risks with that.

If you're not on NixOS, this is would not be handled by nixpkgs at all.
