From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otel-desktop-viewer
Date: Sun, 07 Apr 2024 14:59:24 +0000
Message-ID: <301925.c2041497575@nixpkgs.nixlore.dev>
In-Reply-To: <301925@nixpkgs.nixlore.dev>
References: <301925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301925#issuecomment-2041497575
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @seh,

It seems the error comes from the Go module `github.com/shoenig/go-m1cpu` used by otel-desktop-viewer which is using the version `0.1.4`. I think the version `0.1.5` or higher will solve this issue.

Sadly I don't have any MacOS device to debug this. You can try to clone the repository, update the module and apply the patch in the derivation.
