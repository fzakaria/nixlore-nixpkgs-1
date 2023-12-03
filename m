From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Sun, 03 Dec 2023 00:10:31 +0000
Message-ID: <270696.rc1412898648@nixpkgs.nixlore.dev>
In-Reply-To: <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.patch.9edc010c01b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1412898648
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> +# Organizing packages with callPackage {#chap-organizing}

In the documentation team we've established that the Nixpkgs manual should only serve as reference documentation. This however is not really reference docs, but rather a [Tutorial or a Guide](https://nix.dev/contributing/documentation/diataxis), which should go to https://nix.dev ([source](https://github.com/NixOS/nix.dev)) instead. Could you PR this file to there instead?
