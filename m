From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: Added the option to load OpenFX plugins
Date: Sun, 01 Sep 2024 17:08:40 +0000
Message-ID: <338464.c2323428401@nixpkgs.nixlore.dev>
In-Reply-To: <338464@nixpkgs.nixlore.dev>
References: <338464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338464#issuecomment-2323428401
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A whole custom module isn’t really needed, and `environment.variables.OFX_SEARCH_PATH = lib.concatStringsSep ":" [ … ];` wouldn’t look much different than a theoretical module.

To be clear: not saying adding it to the wrapper doesn’t make sense or is bad, just enumerating the solution space a bit.
