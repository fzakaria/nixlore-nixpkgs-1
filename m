From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Tue, 19 Nov 2024 09:19:20 +0000
Message-ID: <334397.c2485133243@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2485133243
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora had to embed it because the build system doesn't check hash of the cert downloaded (during build).

The way we package in nixpkgs doesn't require that patch, since there is hash checks.
