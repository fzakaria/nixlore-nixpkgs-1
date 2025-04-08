From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-24: init at 24.0.0
Date: Tue, 08 Apr 2025 12:09:03 +0000
Message-ID: <397042.r2749743041@nixpkgs.nixlore.dev>
In-Reply-To: <397042@nixpkgs.nixlore.dev>
References: <397042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397042#pullrequestreview-2749743041
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution. I'm pretty sure you'd need to add a line for `jdk-24` to both `jdk-darwin.nix` and `jdk-linux.nix` though. The rebuild tags read 0 as of now.

~~And appearantely the `temurin` variants~~ These packages need to go in `pkgs/top-level/all-packages.nix`. (EDIT: didn't realise this was "only" temurin, your PR title suggested it was all JDKs)

And your commit message should be `temurin-{,jre-}bin-24: init at 24.0.0`.

See 3da3ed012b059851d6f7b for an example of how to do all of that :)
