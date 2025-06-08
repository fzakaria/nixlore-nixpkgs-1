From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 12:52:36 +0000
Message-ID: <394440.c2954054275@nixpkgs.nixlore.dev>
In-Reply-To: <394440@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#issuecomment-2954054275
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FAILURE: Build failed with an exception.
> 
> * What went wrong:
> Could not connect to the Gradle daemon.

Hmm, that's interesting. Not sure what the exact reason might be (configuration is taken from the [Gradle section][1] in the docs), but I've explicitly disabled Gradle Daemon as an experimental measure.

@GaetanLepage, coiuld you please re-test with the fresh commit (I don't have a darwin machine to test it)? I've also rebased on top of the fresh `nixos-unstable` to pick the fresher versions

[1]: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gradle.section.md
