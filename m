From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 09:51:15 +0000
Message-ID: <403246.c2844564504@nixpkgs.nixlore.dev>
In-Reply-To: <403246@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246#issuecomment-2844564504
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- yes, gitea fetcher will work with all gitea and forgejo instances, that includes codeberg. You just need to set the `domain` field.
- packages that don't need maintenance are rare. Typically, packages that are part of test setups are being maintained by the people maintaining the thing that is being tested. And especially "example packages" (one of the things hello packages are good for too) should always conform to current conventions in nixpkgs. So even if upstream doesn't change, i wouldn't want this to be left unmaintained. Most packages that are unmaintained in nix are unmaintained because the original maintainer left the project. These packages are left for others to maintain, people that might not know what to look for. This package here might be simple, but these things add up.
- There is various ways. The "Nix User Repository" has less strict rules about hobby projects, and tools like nix flakes allow distributing projects entirely without relying on official nix infrastructure.
- The threshold between "easily abandoned hobby project" and a project i'd consider fit for nixpkgs is somewhat hard to define, and i fear you'd get a different answer depending on who you ask. We really need to work on clearer communication and guidelines about these things. That said: If you have *users* (e.g. active contributors or issue reports) showing an interest, as well as development that doesn't just ignore all outside interactions, that is what i'd say is past the point of "easily abandoned hobby project". I severely doubt anyone is using your particular version of a rust "hello world"...
- github eval is checking formatting. All contributions to nixpkgs must conform to the RFC-style formatting.
