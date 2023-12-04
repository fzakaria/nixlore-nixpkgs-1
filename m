From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.path
Date: Mon, 04 Dec 2023 10:18:15 +0000
Message-ID: <270292.c1838236960@nixpkgs.nixlore.dev>
In-Reply-To: <270292@nixpkgs.nixlore.dev>
References: <270292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270292#issuecomment-1838236960
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, where's the reference documentation for "pkgs"?
Here's another few
- `AAAASomeThingsFailToEvaluate`
- `lib`
- `callPackage`
- `pkgs`
- `pkgsStatic`
- `pkgsCross`
- `_type` (not so much a typical attribute, but a nominal type for "pkgs")

Currently the documentation does not answer the question: what is in Nixpkgs ("pkgs") besides actual packages?

Worryingly, the manual doesn't tell us Nixpkgs is a function, and it awkwardly dances around the term `pkgs`, just like I felt I had to do just now.
