From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 18:32:31 +0000
Message-ID: <271797.rc1416122356@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414563989@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414563989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1416122356
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/propagation.svg b/doc/stdenv/propagation.svg

@roberth I'm okay with preserving the picture, but if we can keep the code simple enough, it might actually be easier/more helpful for a beginner to understand (in addition to the picture?). 

(I say this speaking as a beginner.)

For instance, see the conceptual question I with infinisil above: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414918783

That question came about as I studied the code, not the picture (which conveys much less information, and I agree that is also helpful pedagogically).
