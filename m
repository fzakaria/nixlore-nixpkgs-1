From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.1-grpc-1.56.2
Date: Fri, 27 Sep 2024 15:25:37 +0000
Message-ID: <337110.c2379542266@nixpkgs.nixlore.dev>
In-Reply-To: <337110@nixpkgs.nixlore.dev>
References: <337110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337110#issuecomment-2379542266
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching vagrant is non-viable because Vagrant uses a `gemset.nix` produced by bundix, which is where the version of grpc is locked. I think we'd need to either hand-patch the `gemset.nix` or update Vagrant to master, which contains this fix internally.
