From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Thu, 14 Dec 2023 20:59:02 +0000
Message-ID: <270696.rc1427277294@nixpkgs.nixlore.dev>
In-Reply-To: <270696.rc1412898648@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.rc1412898648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1427277294
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> +# Organizing packages with callPackage {#chap-organizing}

There's a bit of reference level docs in here that really need to stay, since none of this stuff is currently documented at all. I have a WIP post that mentions makeScope which I had to read sources to write because there's no docs.

I'm going to reach out to you on Matrix about stuff we should do to improve the explanation of where things belong, because the current state of confusion is untenable.
