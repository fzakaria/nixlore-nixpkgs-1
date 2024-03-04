From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gopls` can not work in project with go mod `go 1.22`
Date: Mon, 04 Mar 2024 08:22:48 +0000
Message-ID: <293180.c1975980143@nixpkgs.nixlore.dev>
In-Reply-To: <293180@nixpkgs.nixlore.dev>
References: <293180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293180#issuecomment-1975980143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that depend on older go versions are usually not good maintained or need an update.

Lots of the go development tools need to be built with the latest version they should support. If we add a new alias that always points to the latest version, then we can probably forget to update the pinnings for those packages. Bumping the default go version is not always that easy and usually generates a bit of fallout and it is usually better to do that a bit delayed.
