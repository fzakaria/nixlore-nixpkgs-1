From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.24.4 -> 0.24.6
Date: Sun, 29 Dec 2024 00:44:32 +0000
Message-ID: <368952.r2524867231@nixpkgs.nixlore.dev>
In-Reply-To: <368952@nixpkgs.nixlore.dev>
References: <368952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368952#pullrequestreview-2524867231
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've also been plagued by this issue and was debugging this in the past without much success. In my case, I could reliably trigger this by editing any file in a nixpkgs checkout with the nix tree-sitter grammar enabled. Disabling the nix grammar fixed the issue.

This PR fixes the issue reliably with the nix grammar enabled. Thanks a lot. :tada:

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
