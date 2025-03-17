From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support, nuget-to-json: `--netrc` passed to curl and no .netrc in $HOME causing fetch-deps failure
Date: Mon, 17 Mar 2025 13:35:55 +0000
Message-ID: <389194.c2729538738@nixpkgs.nixlore.dev>
In-Reply-To: <389194@nixpkgs.nixlore.dev>
References: <389194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389194#issuecomment-2729538738
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This took me several hours to debug, because no error message whatsoever is shown and it's not clear where the error is coming from.

@corngood what's the ETA on #389338 ? Would you mind if we fix this issue in a separate PR already, since it's pretty annoying and hard to debug for end-users.
