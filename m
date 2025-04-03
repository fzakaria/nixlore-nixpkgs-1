From: "rassie" <rassie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: dockerd randomly segfaults
Date: Thu, 03 Apr 2025 13:17:34 +0000
Message-ID: <392815.c2775760718@nixpkgs.nixlore.dev>
In-Reply-To: <392815@nixpkgs.nixlore.dev>
References: <392815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392815#issuecomment-2775760718
X-GitHub-Login: rassie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, a `go` problem: https://github.com/moby/moby/issues/49513 / https://github.com/golang/go/issues/73141, with a fix at https://go-review.googlesource.com/c/go/+/662496.
