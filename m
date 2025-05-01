From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 09:15:16 +0000
Message-ID: <403246.r2809402105@nixpkgs.nixlore.dev>
In-Reply-To: <403246@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246#pullrequestreview-2809402105
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These `hello` packages are typically used more for testing than to learn packaging.

See also: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3Anixos%2Ftests+pkgs.hello&type=code

These are used to make sure the tooling for a language is working, or to make sure nix itself is working. They often serve as an input for tests that need to call just some random binary with predicable stdout.

Currently, this PR does not have any motivation for this package addition. There is no added tests that'd make rust more reliable. Therefore, i don't think this is actually a necessary addition.

Also, please read CONTRIBUTING.md and the readme in `pkgs/` more carefully. There are various things in this small PR that are not/no longer accepted in nixpkgs.

I am also NOT keen on the idea of adding more questionable easily-abandoned hobby projects to nixpkgs. You can package your project yourself, e.g. using flakes - but putting it in nixpkgs needs to meet the minimum requirements of quality assurance, i honestly can't see that here.

If you do want to contribute, i am sure there is things you can work on. But i don't think this is it.
