From: "pombredanne" <pombredanne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 15:13:39 +0000
Message-ID: <421125.c3390702081@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3390702081
X-GitHub-Login: pombredanne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h0nIg FWIW, for Ruby, (because you have a screen shot in the main body text of this PR), the platform qualifier is not needed for the "ruby" platform, as this is implied and default. See https://github.com/package-url/purl-spec/blob/505dca561f6d6f1f1f0ebb6b5c36c6aa2516d98d/types/gem-definition.json#L29 

Also of interest, we are working on PURL validators that may come handy to keep things in check!
