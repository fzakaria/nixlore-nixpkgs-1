From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-task: 3.38.0 -> 3.39.2
Date: Tue, 08 Oct 2024 21:42:58 +0000
Message-ID: <347340.c2400874736@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340#issuecomment-2400874736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just run go mod update on the package.

> is there a document how hash and vendorHash are calculated? Looks like it's not base64(sha256()) of content of refs/tags/v${version}.tar.gz or go.mod

It is the nix hashed output of go mod vendor in a directory.
