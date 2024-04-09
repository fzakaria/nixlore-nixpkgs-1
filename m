From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Tue, 09 Apr 2024 12:35:58 +0000
Message-ID: <297627.r1970533515@nixpkgs.nixlore.dev>
In-Reply-To: <297627@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#pullrequestreview-1970533515
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this! Tested by reverting last version update, running `nix-shell ./maintainers/scripts/update.nix --argstr package davinci-resolve`, and confirming output is same as before revert.

Comments are mostly nits.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
