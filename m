From: "Baltoli" <Baltoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: allow dependency sources to be stored in fixed-output derivation
Date: Fri, 01 Mar 2024 13:54:28 +0000
Message-ID: <292323.c1973247838@nixpkgs.nixlore.dev>
In-Reply-To: <292323@nixpkgs.nixlore.dev>
References: <292323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292323#issuecomment-1973247838
X-GitHub-Login: Baltoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you find scala-maven-plugin is more comfortable than sbt?

We have a big mixed Scala / Java codebase that's all built with Maven; the decision on a build tool predates my stewardship of it so I'm not 100% sure of the reasoning. Certainly it's worked nicely for us so far!

Thanks for the review, much appreciated!
