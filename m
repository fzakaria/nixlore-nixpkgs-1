From: "trim21" <trim21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-task: 3.38.0 -> 3.39.2
Date: Tue, 08 Oct 2024 21:25:30 +0000
Message-ID: <347340.c2400849907@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340#issuecomment-2400849907
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to write a script to generate new default.nix file once new version of go-task are release, is there a document how hash and vendorHash are calculated? Looks like it's not `base64(sha256())` of content of `refs/tags/v${version}.tar.gz` or`go.mod`
